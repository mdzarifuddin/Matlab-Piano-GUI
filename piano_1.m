function varargout = piano_1(varargin)
% PIANO_1 MATLAB code for piano_1.fig
%      PIANO_1, by itself, creates a new PIANO_1 or raises the existing
%      singleton*.
%
%      H = PIANO_1 returns the handle to a new PIANO_1 or the handle to
%      the existing singleton*.
%
%      PIANO_1('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PIANO_1.M with the given input arguments.
%
%      PIANO_1('Property','Value',...) creates a new PIANO_1 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before piano_1_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to piano_1_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help piano_1

% Last Modified by GUIDE v2.5 13-Jul-2018 11:54:36

% Begin initialization code - DO NOT EDIT

global x fs t
fs=5e3;
t=0:1/fs:1;

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @piano_1_OpeningFcn, ...
                   'gui_OutputFcn',  @piano_1_OutputFcn, ...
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


% --- Executes just before piano_1 is made visible.
function piano_1_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to piano_1 (see VARARGIN)

% Choose default command line output for piano_1
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes piano_1 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = piano_1_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in k1.
function k1_Callback(hObject, eventdata, handles)
% hObject    handle to k1 (see GCBO)
global x fs t 
k1=0.5*sin(2*pi*27.5*t);
sound(k1,30000)
x = [x k1];
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



% --- Executes on button press in k2.
function k2_Callback(hObject, eventdata, handles)
% hObject    handle to k2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k2=0.5*sin(2*pi*30.87*t);
sound(k2,30000)
x = [x k2];

% --- Executes on button press in k3.
function k3_Callback(~, eventdata, handles)
% hObject    handle to k3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k3=0.5*sin(2*pi*32.70*t);
sound(k3,30000)
x = [x k3];

% --- Executes on button press in k4.
function k4_Callback(hObject, eventdata, handles)
% hObject    handle to k4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k4=0.5*sin(2*pi*36.71*t);
sound(k4,30000)
x = [x k4];

% --- Executes on button press in k5.
function k5_Callback(hObject, eventdata, handles)
% hObject    handle to k5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k5=0.5*sin(2*pi*41.20*t);
sound(k5,30000)
x = [x k5];

% --- Executes on button press in k6.
function k6_Callback(hObject, eventdata, handles)
% hObject    handle to k6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k6=0.5*sin(2*pi*43.63*t);
sound(k6,30000)
x = [x k6];

% --- Executes on button press in k7.
function k7_Callback(hObject, eventdata, handles)
% hObject    handle to k7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
k7=0.5*sin(2*pi*49*t);
sound(k7,30000)
x = [x k7];

% --- Executes on button press in L1.
function L1_Callback(hObject, eventdata, handles)
% hObject    handle to L1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
L1=0.5*sin(2*pi*29.14*t);
sound(L1,30000)
x = [x L1];

% --- Executes on button press in L2.
function L2_Callback(hObject, eventdata, handles)
% hObject    handle to L2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t 
L2=0.5*sin(2*pi*34.65*t);
sound(L2,30000)
x = [x L2];

% --- Executes on button press in L3.
function L3_Callback(hObject, eventdata, handles)
% hObject    handle to L3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t
L3=0.5*sin(2*pi*38.89*t);
sound(L3,30000)
x = [x L3];

% --- Executes on button press in L4.
function L4_Callback(hObject, eventdata, handles)
% hObject    handle to L4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t
L4=0.5*sin(2*pi*46.25*t);
sound(L4,30000)
x = [x L4];

% --- Executes on button press in L5.
function L5_Callback(hObject, eventdata, handles)
% hObject    handle to L5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t
L5=0.5*sin(2*pi*51.91*t);
sound(L5,30000)
x = [x L5];

% --- Executes on button press in pushbutton17.
function pushbutton17_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in Save.
function Save_Callback(hObject, eventdata, handles)
% hObject    handle to Save (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x
audiowrite('piano_tone.wav',x,30000)


% --- Executes on button press in play.
function play_Callback(hObject, eventdata, handles)
% hObject    handle to play (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x fs t
sound(x,30000)


% --- Executes on button press in Reload.
function Reload_Callback(hObject, eventdata, handles)
% hObject    handle to Reload (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x
x = 0;
