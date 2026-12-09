with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;
with Ada.Command_Line;
procedure Main is
   Input_File  : File_Type;
   Report_File : File_Type;
   Checked     : Natural := 0;
   Overdue     : Natural := 0;
   Today       : constant Time := Clock;

   function Parse_Date (S : String) return Time is
      Y : Year_Number := Year_Number'Value(S(S'First .. S'First + 3));
      M : Month_Number := Month_Number'Value(S(S'First + 5 .. S'First + 6));
      D : Day_Number := Day_Number'Value(S(S'First + 8 .. S'First + 9));
   begin
      return Time_Of(Y, M, D);
   end Parse_Date;

   function Field (Line : String; Number : Positive) return String is
      Start : Positive := Line'First;
      Current : Positive := 1;
   begin
      for I in Line'Range loop
         if Line(I) = ';' then
            if Current = Number then return Line(Start .. I - 1); end if;
            Current := Current + 1;
            Start := I + 1;
         end if;
      end loop;
      if Current = Number and Start <= Line'Last then return Line(Start .. Line'Last); end if;
      return "";
   end Field;
begin
   Open(Input_File, In_File, "3_io/task_1_ada/loans.csv");
   Create(Report_File, Out_File, "3_io/task_1_ada/overdue_report.txt");
   Put_Line(Report_File, "Отчёт о просроченных книгах");
   while not End_Of_File(Input_File) loop
      declare
         Line : constant String := Get_Line(Input_File);
         Reader : constant String := Field(Line, 1);
         Book   : constant String := Field(Line, 2);
         Due    : constant String := Field(Line, 3);
      begin
         if Line'Length > 0 and then Line(Line'First) /= '#' and then Reader /= "" and then Due'Length = 10 then
            Checked := Checked + 1;
            if Parse_Date(Due) < Today then
               Overdue := Overdue + 1;
               declare
                  Message : constant String := Reader & " — «" & Book & "», срок возврата " & Due & " (просрочено)";
               begin
                  Put_Line(Message);
                  Put_Line(Report_File, Message);
               end;
            end if;
         end if;
      end;
   end loop;
   Close(Input_File);
   Put_Line(Report_File, "Всего проверено записей: " & Natural'Image(Checked));
   Put_Line(Report_File, "Просрочено: " & Natural'Image(Overdue));
   Close(Report_File);
   Put_Line("Проверено записей: " & Natural'Image(Checked));
   Put_Line("Найдено просроченных книг: " & Natural'Image(Overdue));
   Put_Line("Отчёт сохранён: 3_io/task_1_ada/overdue_report.txt");
exception
   when Name_Error => Put_Line("Не найден входной файл 3_io/task_1_ada/loans.csv");
   when Constraint_Error => Put_Line("Ошибка формата даты. Используйте ГГГГ-ММ-ДД.");
end Main;
