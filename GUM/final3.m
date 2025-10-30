function varargout = final3(varargin)
% FINAL3 MATLAB code for final3.fig
%      FINAL3, by itself, creates a new FINAL3 or raises the existing
%      singleton*.
%
%      H = FINAL3 returns the handle to a new FINAL3 or the handle to
%      the existing singleton*.
%
%      FINAL3('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in FINAL3.M with the given input arguments.
%
%      FINAL3('Property','Value',...) creates a new FINAL3 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before final3_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to final3_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help final3

% Last Modified by GUIDE v2.5 12-May-2020 08:26:59

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @final3_OpeningFcn, ...
                   'gui_OutputFcn',  @final3_OutputFcn, ...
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


% --- Executes just before final3 is made visible.
function final3_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to final3 (see VARARGIN)

% Choose default command line output for final3
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes final3 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = final3_OutputFcn(hObject, eventdata, handles) 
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


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
n=get(handles.edit1,'userdata');
n=n+1;
set(handles.edit1,'userdata',n)
a=get(handles.pushbutton1,'userdata');
x=str2num(get(handles.edit1,'string'));
a=[a;x];
set(handles.pushbutton1,'userdata',a)
set(handles.edit1,'string','')
set(handles.text2,'string',['请输入第',num2str(n+1),'个数'])
set(handles.uitable1,'data',a)

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
a=get(handles.pushbutton1,'userdata');
amean=mean(a);
la=length(a);
for i=1:la
    sa(i)=(a(i)-amean)^2
end
sa=sum(sa);
astd=(sa/(la-1))^(1/2);
set(handles.text4,'string',num2str(amean))
set(handles.text6,'string',num2str(astd))
