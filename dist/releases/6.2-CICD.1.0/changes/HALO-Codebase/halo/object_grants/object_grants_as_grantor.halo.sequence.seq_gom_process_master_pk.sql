-- liquibase formatted sql
-- changeset HALO:1764246143017 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_process_master_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_process_master_pk.sql:null:3e579ac84a960a3472a20f8639787948f349d3b9:create

grant select on halo.seq_gom_process_master_pk to halodb;

