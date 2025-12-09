-- liquibase formatted sql
-- changeset HALO:1764246144776 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_whodd_cluster_members_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_whodd_cluster_members_pk.sql:null:60da144a2fdc2a4ef827a153e9696c804b687d24:create

grant select on halo.seq_gom_whodd_cluster_members_pk to halodb;

