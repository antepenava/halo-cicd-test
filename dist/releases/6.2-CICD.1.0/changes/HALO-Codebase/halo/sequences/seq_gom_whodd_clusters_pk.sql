-- liquibase formatted sql
-- changeset HALO:1764328933475 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_whodd_clusters_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_whodd_clusters_pk.sql:null:5953a58b922dbf96c884ff8cb20cccf4b69193e5:create

create sequence halo.seq_gom_whodd_clusters_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
2000 order nocycle nokeep noscale global;

