-- liquibase formatted sql
-- changeset HALO:1764324641710 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_capa_x_task_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_capa_x_task_seq.sql:null:34d8967ff4f6cfb85aae92baaa3fc5a28684027a:create

grant alter on halo.gom_capa_x_task_seq to halodb;

grant select on halo.gom_capa_x_task_seq to halodb;

-- grant select on halo.gom_capa_x_task_seq to insiferoot;

