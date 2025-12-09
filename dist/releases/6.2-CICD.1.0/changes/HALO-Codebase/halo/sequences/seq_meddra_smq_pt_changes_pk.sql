-- liquibase formatted sql
-- changeset HALO:1764328938591 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_pt_changes_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_pt_changes_pk.sql:null:0de2de5e62a85354231f69b355b7e12d28b33408:create

create sequence halo.seq_meddra_smq_pt_changes_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

