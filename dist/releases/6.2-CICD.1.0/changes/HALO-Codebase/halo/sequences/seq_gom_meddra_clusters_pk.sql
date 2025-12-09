-- liquibase formatted sql
-- changeset HALO:1764328929779 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_meddra_clusters_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_meddra_clusters_pk.sql:null:571efa4fb0c377882bd9a6fd1220f90688eeaa14:create

create sequence halo.seq_gom_meddra_clusters_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

