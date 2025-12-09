-- liquibase formatted sql
-- changeset HALO:1764328926184 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_x_refs_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_x_refs_pk.sql:null:f82b74982a37bbe0ef05b59aa6e0d1e81a2cf13c:create

create sequence halo.seq_gom_e2br3_c_x_refs_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

