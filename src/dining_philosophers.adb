with Ada.Text_IO; use Ada.Text_IO;

procedure Dining_Philosophers is

   -- semaphore for 1 token
   protected type Fork is
      entry Grab;
      procedure Drop;
   private
      Is_Free : Boolean := True;
   end Fork;

   protected body Fork is
      entry Grab when Is_Free is
      begin
         Is_Free := False;
      end Grab;

      procedure Drop is
      begin
         Is_Free := True;
      end Drop;
   end Fork;

   -- array with 5 forks
   Forks : array (0 .. 4) of Fork;

   task type Philosopher (ID : Integer);

   task body Philosopher is
      Left_Fork   : constant Integer := (ID + 1) mod 5;
      Right_Fork  : constant Integer := ID;
      First_Fork  : Integer;
      Second_Fork : Integer;
   begin
      -- change the order of taking forks
      if ID = 4 then
         First_Fork  := Left_Fork;
         Second_Fork := Right_Fork;
      else
         First_Fork  := Right_Fork;
         Second_Fork := Left_Fork;
      end if;

      for I in 1 .. 5 loop
         Put_Line ("Philosopher" & Integer'Image(ID) & " is thinking" & Integer'Image(I) & " times");

         Forks(First_Fork).Grab;
         Forks(Second_Fork).Grab;

         Put_Line ("Philosopher" & Integer'Image(ID) & " is eating" & Integer'Image(I) & " times");

         Forks(Second_Fork).Drop;
         Forks(First_Fork).Drop;
      end loop;
   end Philosopher;

   -- autorun
   P0 : Philosopher (0);
   P1 : Philosopher (1);
   P2 : Philosopher (2);
   P3 : Philosopher (3);
   P4 : Philosopher (4);

begin
   null;
end Dining_Philosophers;