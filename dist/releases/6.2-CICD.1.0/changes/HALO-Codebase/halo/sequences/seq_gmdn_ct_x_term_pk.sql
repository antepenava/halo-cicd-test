-- liquibase formatted sql
-- changeset HALO:1764328922197 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_x_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_x_term_pk.sql:null:ef57f3d2d88aa2bd22f4235870f83642e722a16f:create

create sequence halo.seq_gmdn_ct_x_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

