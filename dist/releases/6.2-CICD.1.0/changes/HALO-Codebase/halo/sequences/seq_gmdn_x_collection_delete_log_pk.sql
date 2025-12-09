-- liquibase formatted sql
-- changeset HALO:1764328922399 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_x_collection_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_x_collection_delete_log_pk.sql:null:626626bdbb02fab9aef98eccd5d8c354618aa426:create

create sequence halo.seq_gmdn_x_collection_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

