-- liquibase formatted sql
-- changeset HALODB:1764329635061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_device_info_gmdn_cts_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_device_info_gmdn_cts_fk.sql:null:0a6743456519d7e70cc42ed15300bb722e1da816:create

alter table halodb.mir_device_info_gmdn_cts
    add constraint ref_mir_device_info_gmdn_cts_fk
        foreign key ( mir_device_info_id )
            references halodb.mir_device_info ( mir_device_info_id )
        enable;

