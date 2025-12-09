-- liquibase formatted sql
-- changeset HALO:1764328917789 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_master_x_territory_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_master_x_territory_seq.sql:null:0b4d157937c528ed276308fd8b3cdd84759df055:create

create sequence halo.gom_process_master_x_territory_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

