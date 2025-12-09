-- liquibase formatted sql
-- changeset HALODB:1764329635119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_device_info_mir_device_class_ivdr_type.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_device_info_mir_device_class_ivdr_type.sql:null:81125e7769d32e34224def85f6f5b9e31197488b:create

alter table halodb.mir_device_info
    add constraint ref_mir_device_info_mir_device_class_ivdr_type
        foreign key ( mir_device_class_ivdr_id )
            references halodb.mir_device_class_ivdr ( mir_device_class_ivdr_id )
        enable;

