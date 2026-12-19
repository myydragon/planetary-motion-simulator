program solar_system
  use newton_forces
  use acceleration
  use verlet
  implicit none
  real(selected_real_kind(20,100)) :: time, step, current
  integer(kind=16) :: num, i, steps, checkup, returns, written, j, k
  integer(kind=4) :: place, ios
  real(selected_real_kind(20,100)), allocatable :: objects(:,:), forces(:,:), accelerations(:,:), newobjects(:,:)
  character(20), allocatable :: names(:,:)
  character(200) :: line, inputfile, outputfile
  
  ! number
  ! length of step, number of steps
  ! checkup, how often to write
  ! name, mass, x, y, z, vx, vy, vz
  
  ! the terminal commands
  ! gfortran forces_mod.f90 acceleration_mod.f90 verlet_mod.f90 planet_simulator.f90
  ! ./a.out planets.txt
  
  ! get the input file's name
  call get_command_argument(1,inputfile)
  
  !open the input file
  open(unit=2,file=inputfile,iostat=ios,action='read')
  if (ios /= 0) then
    print *, 'ERROR in opening file ', inputfile, ios
    stop
  end if 
  
  ! reading the number of objects and allocating the array holding their information accordingly
  read (2,*,iostat=ios) num
  if (ios /= 0) then
    print *, 'ERROR around line 1 in file ', inputfile, ios
    stop
  end if
  allocate(objects(num,7))
  allocate(newobjects(num,7))
  allocate(forces(num,3))
  allocate(accelerations(num,3))
  allocate(names(3,num))
  
  
  ! reading the length of a step (in days) and the number of steps, assigning them and calculating the total length
  read (2,*,iostat=ios) step, steps
  if (ios /= 0) then
    print *, 'ERROR around line 2 in file ', inputfile, ios
    stop
  end if
  time = step * steps
  
  ! reading how often to print how the code is doing and how often to write into the file
  read (2,*,iostat=ios) checkup, returns
  if (ios /= 0) then
    print *, 'ERROR around line 3 in file ', inputfile, ios
    stop
  end if
  
  ! going through the lines of the file for the object's properties and assigns them to the array
  ! 1 is mass, 2-4 are position and 5-7 are velocity
  do i=1,num
    read (2,*,iostat=ios) line,objects(i,1),objects(i,2),objects(i,3),objects(i,4),objects(i,5),objects(i,6),objects(i,7)
    if (ios /= 0) then
      print *, 'ERROR around line', i+3, 'in file ', inputfile, ios
      stop
    end if
    names(:,i) = line
    objects(i,5:7) = (objects(i,5:7) * 1000) ! km/s -> m/s
  end do
  
  close(2)
  
  ! the algorithm
  
  outputfile = 'output.csv'
  !call get_command_argument(2,outputfile) ! remove the comment if you want to give the output file's name as input
  
  ! open the file for the output
  open(unit=1, file=outputfile, iostat=ios)
  if (ios /= 0) then
    print *, 'ERROR in opening file ', outputfile, ios
    stop
  end if
  ! write the names into the first line, three times each so there's same number of them as coordinates
  write(1,'(*((a10),:,","))') names(:,:)
  
  ! setup the counter for how many times the values have been written into the file
  written = 0
  
  do i=1,steps
    current = step * i ! time at the current step (in days)
    newobjects = next(num, objects, step) ! the values for the current step from verlet_mod
    objects = newobjects
    if (mod(i,returns) == 0) then ! write into the file every returns step
      write(1,'(*((f40.0),:,","))') [((objects(j,k),k=2,4),j=1,num)]
      written = written + 1
    end if
    if (mod(i, checkup) == 0) then ! print onto the screen every checkup step
      print '(a,i0)', "The number of objects is ", num
      print '(a,f0.0,a,i0,a)', "The time is now ", current, " days and it has been ", i, " steps since the beginning"
      print '(i0,a)', written, ' iteration steps have been written into the file'
      do j=1,num ! print each object's name position and position
        print '(a,3f30.0)',  names(1,j),[(objects(j,k),k=2,4)]
      end do
    end if
  end do
  
  close(1)
  
  ! print the total length of the simulation
  print '(a,f10.2,a)', 'the total length of the simulation is', time, ' days'
  
end program solar_system
