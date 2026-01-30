function plot_export(fig,name,PATH,format,verbose,vars_to_save)

arguments
	fig (1,1) matlab.ui.Figure
	name {mustBeText}
	PATH {mustBeFolder} = '/proyectos/matlab/exported_plots'
	format {mustBeText} = {'fig','png'}
	verbose logical = true
	vars_to_save {mustBeText} = string.empty
end

if verbose,fprintf('Exporting: '),end

if any(contains(format,'fig'))
	saveas(fig,[fullfile(PATH,name),'.fig'])
	if verbose,fprintf('<strong>fig</strong>, '),end
end
if any(contains(format,'png'))
	exportgraphics(fig,[fullfile(PATH,name),'.png'])
	if verbose,fprintf('<strong>png</strong>, '),end
end
if any(contains(format,'svg'))
	saveas(fig,[fullfile(PATH,name),'.svg'])
	if verbose,fprintf('<strong>svg</strong>, '),end
end
if any(contains(format,'pdf'))
	exportgraphics(fig,[fullfile(PATH,name),'.pdf'],'ContentType','vector')
	if verbose,fprintf('<strong>pdf</strong>, '),end
end

if ~isempty(vars_to_save)
	vars_struct = struct();
	for i = 1:length(vars_to_save)
		var_name = vars_to_save(i);
		if evalin('caller',sprintf('exist(''%s'',''var'')',var_name))
			vars_struct.(char(var_name)) = evalin('caller',char(var_name));
		else
			warning('Variable ''%s'' not found in workspace',var_name)
		end
	end
	save(fullfile(PATH,[name,'.mat']),'-struct','vars_struct')
	if verbose,fprintf('<strong>mat</strong>, '),end
end

if verbose,fprintf('\b\b in %s\n\n',fullfile(PATH)),end


