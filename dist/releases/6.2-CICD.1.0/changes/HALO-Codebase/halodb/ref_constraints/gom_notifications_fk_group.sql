-- liquibase formatted sql
-- changeset HALODB:1764329631713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_notifications_fk_group.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_notifications_fk_group.sql:null:48ee2149562807e25ffa8c787822178ae9e86014:create

alter table halodb.gom_notifications
    add constraint gom_notifications_fk_group
        foreign key ( group_id )
            references halodb.gom_usergroups ( usergroup_id )
        disable;

