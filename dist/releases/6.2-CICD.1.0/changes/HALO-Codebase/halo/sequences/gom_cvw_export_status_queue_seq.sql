-- liquibase formatted sql
-- changeset HALO:1764328913591 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_cvw_export_status_queue_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_cvw_export_status_queue_seq.sql:null:1e37c90fc13db7cc3b0512e27c30f0ddb33ef3d6:create

create sequence halo.gom_cvw_export_status_queue_seq minvalue 1 maxvalue 999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

