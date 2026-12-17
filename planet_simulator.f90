program solar_system
  use newton_forces
  use acceleration
  use verlet
  implicit none
  real(selected_real_kind(20,100)) :: time, step, current
  integer(kind=16) :: num, i, steps, checkup, returns, written, j, k
  integer(kind=4) :: place
  real(selected_real_kind(20,100)), allocatable :: objects(:,:), forces(:,:), accelerations(:,:), newobjects(:,:)
  character(20), allocatable :: names(:,:)
  character(200) :: line
  
  ! number
  ! length of simulation, number of steps
  ! checkup, how often to write
  ! mass, x, y, z, vx, vy, vz
  
  ! the terminal commands
  ! gfortran forces_mod.f90 acceleration_mod.f90 verlet_mod.f90 planet_simulator.f90
  ! ./a.out < planets.txt
  
  
  ! reading the number of objects and allocating the array holding their information accordingly
  read (*,*) num
  allocate(objects(num,7))
  allocate(newobjects(num,7))
  allocate(forces(num,3))
  allocate(accelerations(num,3))
  allocate(names(3,num))

  
  ! reading the length of a step (in days) and the number of steps, assigning them and calculating the total length
  read (*,*) step, steps
  time = step * steps
  
  ! reading how often to print how the code is doing and how often to write into the file
  read (*,*) checkup, returns
  
  !read (*,'(a,a,a,a)') names(1), names(2), names(3), names(4)
  
  ! going through the lines of the file for the object's properties and assigns them to the array
  ! 1 is mass, 2-4 are position and 5-7 are velocity
  do i=1,num
    read (*,*) line,objects(i,1),objects(i,2),objects(i,3),objects(i,4),objects(i,5),objects(i,6),objects(i,7)
    names(:,i) = line
    objects(i,5) = (objects(i,5) * 1000) ! km/s -> m/s
    objects(i,6) = (objects(i,6) * 1000) ! km/s -> m/s
    objects(i,7) = (objects(i,7) * 1000) ! km/s -> m/s
  end do
    
  ! the algorithm
  
  ! open the file for the output
  open(unit=1, file='output.csv')
  write(1,'(*((a10),:,","))') names(:,:)
  
  written = 0
  
  
  do i=1,steps
    current = step * i
    newobjects = next(num, objects, step)
    objects = newobjects
    if (mod(i,returns) == 0) then
      write(1,'(*((f40.0),:,","))') [((objects(j,k),k=2,4),j=1,num)]
      written = written + 1
    end if
    if (mod(i, checkup) == 0) then
      print '(a,i0)', "The number of objects is ", num
      print '(a,f0.0,a,i0,a)', "The time is now ", current, " days and it has been ", i, " steps since the beginning"
      print '(i0,a)', written, ' iteration steps have been written into the file'
      do j=1,num
      !print '(a,3f40.0)',  [((names(1,j),(objects(j,k),k=2,4)),j=1,num)]
      print '(a,3f30.0)',  names(1,j),[(objects(j,k),k=2,4)]
      end do
    end if
  end do
  
  
end program solar_system
