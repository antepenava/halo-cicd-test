-- liquibase formatted sql
-- changeset HALO:1764328941679 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_implant_duration_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_implant_duration_pk.sql:null:af32f5e3882d09cb93cbf35ceb4c4ad15ec85869:create

create sequence halo.seq_mir_implant_duration_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

