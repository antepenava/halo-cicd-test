-- liquibase formatted sql
-- changeset HALO:1764324646157 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_user_widgets_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_user_widgets_seq.sql:null:c57baadfd8fdd9ea398b7a426faee163fd8d6391:create

grant alter on halo.gom_user_widgets_seq to halodb;

grant select on halo.gom_user_widgets_seq to halodb;

-- grant select on halo.gom_user_widgets_seq to insiferoot;

