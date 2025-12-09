-- liquibase formatted sql
-- changeset HALO:1764328939350 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_tree_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_tree_pk.sql:null:4cebc5319119238b3e76cbb4103d306751bfb4aa:create

create sequence halo.seq_meddra_tree_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

