export class Classroom {
  id: string;
  name: string;
  building: string;
  capacity: number;
  hasProjector: boolean;
  hasComputer: boolean;

  constructor(id: string, name: string, building: string, capacity: number,
    hasProjector: boolean = false, hasComputer: boolean = false) {
    this.id = id;
    this.name = name;
    this.building = building;
    this.capacity = capacity;
    this.hasProjector = hasProjector;
    this.hasComputer = hasComputer;
  }
}