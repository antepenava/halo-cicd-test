-- liquibase formatted sql
-- changeset HALO:1764246134052 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_master_action_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_master_action_seq.sql:null:a7fb00acfc2e3b269cce4089b0356d1cc0e94bad:create

grant select on halo.gom_master_action_seq to halodb;

