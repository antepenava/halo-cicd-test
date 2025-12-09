-- liquibase formatted sql
-- changeset HALO:1764328931908 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rmd_x_territory_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rmd_x_territory_delete_log_pk.sql:null:92c851092ae0a06955f133bac5e1d68d4a11dc65:create

create sequence halo.seq_gom_rmd_x_territory_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

