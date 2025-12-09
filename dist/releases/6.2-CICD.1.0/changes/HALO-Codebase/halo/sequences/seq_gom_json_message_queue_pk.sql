-- liquibase formatted sql
-- changeset HALO:1764328928502 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_json_message_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_json_message_queue_pk.sql:null:0650c9d12adb50a7243c1ebeb221c043b1784f37:create

create sequence halo.seq_gom_json_message_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

