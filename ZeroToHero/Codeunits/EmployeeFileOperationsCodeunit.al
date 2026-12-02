codeunit 50102 EmployeeFileOperatoins
{
    internal procedure UploadEmployeeFile(EmployeeRegistrationNumber: Integer)
    var
        EmployeeRegistrations: Record EmployeeRegistrations;
        EmployeeFileName: Text;
        FileInstream: InStream;
        FileOutStream: OutStream;
    begin
        EmployeeFileName := 'EmployeeFile.pdf';
        EmployeeRegistrations.Get(EmployeeRegistrationNumber);
        if UploadIntoStream('Upload Employee File', '', '', EmployeeFileName, FileInstream) then begin
            EmployeeRegistrations.EmployeeFile.CreateOutStream(FileOutStream);
            CopyStream(FileOutStream, FileInstream);
            EmployeeRegistrations.Modify();
        end;
    end;

    internal procedure DownloadEmployeeFile(EmployeeRegistrationNumber: Integer)
    var
        EmployeeRegistrations: Record EmployeeRegistrations;
        EmployeeFileName: Text;
        FileInstream: InStream;
    begin
        EmployeeFileName := 'EmployeeFile.pdf';
        EmployeeRegistrations.Get(EmployeeRegistrationNumber);
        EmployeeRegistrations.CalcFields(EmployeeFile);
        if EmployeeRegistrations.EmployeeFile.HasValue() then begin
            EmployeeRegistrations.EmployeeFile.CreateInStream(FileInstream);
            DownloadFromStream(FileInstream, 'Download Employee File', '', '', EmployeeFileName);
        end;
    end;

    internal procedure ViewFile(EmployeeRegistrationNumber: Integer)
    var
        EmployeeRegistrations: Record EmployeeRegistrations;
        EmployeeFileName: Text;
        FileInstream: InStream;
    begin
        EmployeeFileName := 'EmployeeFile.pdf';
        EmployeeRegistrations.Get(EmployeeRegistrationNumber);
        EmployeeRegistrations.CalcFields(EmployeeFile);
        if EmployeeRegistrations.EmployeeFile.HasValue() then begin
            EmployeeRegistrations.EmployeeFile.CreateInStream(FileInstream);
            ViewFromStream(FileInstream, EmployeeFileName);
        end;
    end;

    internal procedure DownloadEmployeeInfo(EmployeeRegistration: Record EmployeeRegistrations)
    var
        TempBlob: Codeunit "Temp Blob";
        FileOutStream: OutStream;
        FileInstream: InStream;
        EmployeeInfoFileName: Text;
    begin
        EmployeeInfoFileName := 'EmployeeInfo.txt';
        TempBlob.CreateOutStream(FIleOutStream);
        FIleOutStream.WriteText('Employee Registration Number: ' + Format(EmployeeRegistration.EmployeeRegistrationNumber));
        FileOutstream.WriteText();
        FIleOutStream.WriteText('Employee Name: ' + Format(EmployeeRegistration.EmployeeName));
        TempBlob.CreateInStream(FileInstream);
        DownloadFromStream(FileInstream, '', '', '', EmployeeInfoFileName);
    end;
}