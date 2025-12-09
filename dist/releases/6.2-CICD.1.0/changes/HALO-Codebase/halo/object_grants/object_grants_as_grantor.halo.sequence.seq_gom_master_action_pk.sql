-- liquibase formatted sql
-- changeset HALO:1764246142296 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_master_action_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_master_action_pk.sql:null:29e51a67f43b6421090dd172266603e5f08a36ee:create

grant select on halo.seq_gom_master_action_pk to halodb;

