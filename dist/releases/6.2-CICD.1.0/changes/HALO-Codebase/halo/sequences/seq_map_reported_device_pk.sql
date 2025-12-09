-- liquibase formatted sql
-- changeset HALO:1764328934738 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_map_reported_device_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_map_reported_device_pk.sql:null:0fe6ba4bbd0b6f0f6f1765ffc14893b6b75779f4:create

create sequence halo.seq_map_reported_device_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

