-- liquibase formatted sql
-- changeset HALO:1764246145042 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_id_utk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_id_utk.sql:null:050e8f0d598006d7d0d7e2f60e2787e72b0cbce2:create

grant select on halo.seq_id_utk to halodb;

