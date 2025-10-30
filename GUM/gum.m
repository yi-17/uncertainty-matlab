function varargout = gum(varargin)
% GUM MATLAB code for gum.fig
%      GUM, by itself, creates a new GUM or raises the existing
%      singleton*.
%
%      H = GUM returns the handle to a new GUM or the handle to
%      the existing singleton*.
%
%      GUM('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUM.M with the given input arguments.
%
%      GUM('Property','Value',...) creates a new GUM or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before gum_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to gum_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help gum

% Last Modified by GUIDE v2.5 11-May-2020 17:35:49

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @gum_OpeningFcn, ...
                   'gui_OutputFcn',  @gum_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before gum is made visible.
function gum_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to gum (see VARARGIN)

% Choose default command line output for gum
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes gum wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = gum_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit2_Callback(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit2 as text
%        str2double(get(hObject,'String')) returns contents of edit2 as a double


% --- Executes during object creation, after setting all properties.
function edit2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit3_Callback(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit3 as text
%        str2double(get(hObject,'String')) returns contents of edit3 as a double


% --- Executes during object creation, after setting all properties.
function edit3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
format long
nnnnn=get(handles.text2,'userdata');
nnnnn=nnnnn+1;
set(handles.text2,'userdata',nnnnn)
xname=get(handles.edit1,'string');
xmean=get(handles.edit2,'string');
xstd=get(handles.edit3,'string');
eval(['x',num2str(nnnnn),'={xname,',xmean,',',xstd,'};'])
aaaaa=get(handles.pushbutton1,'userdata');
eval(['aaaaa=[aaaaa;x',num2str(nnnnn),'];'])
set(handles.pushbutton1,'userdata',aaaaa)
set(handles.edit1,'string','')
set(handles.edit2,'string','')
set(handles.edit3,'string','')
aaaaaa=get(handles.uitable1,'data');
aaaaaa{nnnnn,1}=xname;
aaaaaa{nnnnn,2}=xmean;
aaaaaa{nnnnn,3}=xstd;
set(handles.uitable1,'data',aaaaaa)


function edit4_Callback(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit4 as text
%        str2double(get(hObject,'String')) returns contents of edit4 as a double


% --- Executes during object creation, after setting all properties.
function edit4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
format long
aaaaa=get(handles.pushbutton1,'userdata');
yyyyy=get(handles.edit4,'string');
xname=aaaaa(:,1);
xmean=aaaaa(:,2);
xstd=aaaaa(:,3);
bbbbb=length(xname);
ystd2=0;
for j=1:bbbbb
for i=1:bbbbb
    eval([xname{i},'=xmean{i};'])
end
    eval([xname{j},'=sym(xname{j});'])
    syms yyyyyy
    yyyyyy=eval(yyyyy);
    eval(['dy',xname{j},'=diff(yyyyyy,',xname{j},')'])
end
for i=1:bbbbb
    eval([xname{i},'=xmean{i}'])
    eval([xname{i},'std=xstd{i}'])
    ystd2=ystd2+eval([xname{i},'std^2*dy',xname{i},'^2']);
end
ymean=eval(yyyyy);
ystd=double(ystd2^(1/2));
yystd=2*ystd;
set(handles.text7,'string',num2str(ymean))
set(handles.text9,'string',num2str(ystd))
set(handles.text11,'string',num2str(yystd))
