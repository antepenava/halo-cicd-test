-- liquibase formatted sql
-- changeset HALO:1764328940122 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_distrib_country_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_distrib_country_pk.sql:null:2460883737c4d790bd9fd4945fe1fdf54334fd79:create

create sequence halo.seq_mir_dev_distrib_country_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

