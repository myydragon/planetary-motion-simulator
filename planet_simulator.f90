program solar_system
  use newton_forces
  use acceleration
  use verlet
  implicit none
  real(selected_real_kind(20,100)) :: time, step, dt
  integer(kind=16) :: num, i, steps, checkup, returns, written, j, k
  real(selected_real_kind(20,100)), allocatable :: objects(:,:), forces(:,:), accelerations(:,:)
  
  ! number
  ! length of simulation, number of steps
  ! checkup, how often to write
  ! mass, x, y, z, vx, vy, vz
  
  
  ! reading the number of objects and allocating the array holding their information accordingly
  read (*,*) num
  allocate(objects(num,7))
  allocate(forces(num,3))
  allocate(accelerations(num,3))
  
  ! reading the total length of the simulation and the number of steps, assigning them and calculating the size of each step
  read (*,*) time, steps
  step = time/steps
  
  ! reading how often to print how the code is doing
  read (*,*) checkup, returns
  
  ! going through the lines of the file for the object's properties and assigns them to the array
  ! 1 is mass, 2-4 are position and 5-7 are velocity
  do i=1,num
    read (*,*) objects(i,1),objects(i,2),objects(i,3),objects(i,4),objects(i,5),objects(i,6),objects(i,7)
    objects(i,1) = objects(i,1)*10.0**24
    objects(i,2) = objects(i,2)*10.0**9
    objects(i,3) = objects(i,3)*10.0**9
  end do
  
  ! the forces the objects cause on each other
  !forces = nf(num, objects)
  
  ! the accelerations
  !accelerations = a(num, objects, forces)
    
  ! the algorithm
  
  ! open the file for the output
  open(unit=1, file='output.csv')
  
  written = 0
  
  do i=1,steps
    dt = step * i
    objects = next(num, objects, step)
    if (mod(i,returns) == 0) then
      write(1,*) objects
      written = written + 1
    end if
    if (mod(i, checkup) == 0) then
      print '(a,i0)', "The number of objects is ", num
      print '(a,f0.0,a,i0,a)', "The time is now ", dt, " and it has been ", i, " steps since the beginning"
      print '(i0,a)', written, ' iteration steps have been written into the file'
      print '(3f20.4)', [((objects(j,k),k=2,4),j=1,num)]
    end if
  end do
  
  
end program solar_system
