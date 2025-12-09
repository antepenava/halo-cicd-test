-- liquibase formatted sql
-- changeset HALO:1764328926721 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_d_8_r_substance_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_d_8_r_substance_pk.sql:null:f0ee8245689810ae82da5bd087f06017519ad8ea:create

create sequence halo.seq_gom_e2br3_d_8_r_substance_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

