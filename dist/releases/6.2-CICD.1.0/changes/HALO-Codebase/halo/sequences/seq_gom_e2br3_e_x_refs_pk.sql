-- liquibase formatted sql
-- changeset HALO:1764328927161 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_e_x_refs_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_e_x_refs_pk.sql:null:5b7c13309ef95e9931453ccf6409413af4f83ca2:create

create sequence halo.seq_gom_e2br3_e_x_refs_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

