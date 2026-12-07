USE actividad1;
ALTER TABLE ciudad
ADD CONSTRAINT ciu_hab_ck CHECK (habitantes>0);