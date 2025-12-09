-- liquibase formatted sql
-- changeset HALO:1764328929423 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_temp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_temp_pk.sql:null:c27d17e41d0f04c92dfb351363a0630b41c67c1f:create

create sequence halo.seq_gom_lv_temp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

