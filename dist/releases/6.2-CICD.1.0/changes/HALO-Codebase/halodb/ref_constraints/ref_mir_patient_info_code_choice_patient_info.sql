-- liquibase formatted sql
-- changeset HALODB:1764329635681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_patient_info_code_choice_patient_info.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_patient_info_code_choice_patient_info.sql:null:057769fe3e283fdbcac50152515428fcddeb57b8:create

alter table halodb.mir_patient_info_code_choice
    add constraint ref_mir_patient_info_code_choice_patient_info
        foreign key ( mir_patient_info_id )
            references halodb.mir_patient_info ( mir_patient_info_id )
        enable;

