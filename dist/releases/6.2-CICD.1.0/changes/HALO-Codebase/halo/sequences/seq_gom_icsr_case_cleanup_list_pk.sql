-- liquibase formatted sql
-- changeset HALO:1764328928443 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_icsr_case_cleanup_list_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_icsr_case_cleanup_list_pk.sql:null:bdbac8a54a2e66a0da5d6dd5bc27e67fa723a8cb:create

create sequence halo.seq_gom_icsr_case_cleanup_list_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

