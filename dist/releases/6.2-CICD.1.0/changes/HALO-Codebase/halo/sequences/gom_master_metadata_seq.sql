-- liquibase formatted sql
-- changeset HALO:1764328916935 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_master_metadata_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_master_metadata_seq.sql:null:b3870cc56abef082bcf9907dbd233ca251861dfc:create

create sequence halo.gom_master_metadata_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

