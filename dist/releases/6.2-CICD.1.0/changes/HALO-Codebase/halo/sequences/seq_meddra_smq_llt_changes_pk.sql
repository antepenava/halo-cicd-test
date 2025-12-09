-- liquibase formatted sql
-- changeset HALO:1764328938523 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_llt_changes_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_llt_changes_pk.sql:null:194aa7d147537989e8396fb018efa1b05dee392c:create

create sequence halo.seq_meddra_smq_llt_changes_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

