-- liquibase formatted sql
-- changeset HALO:1764324897004 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_annotations.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_annotations.sql:null:3e2afa6458f7d7e5fe61812a0140c229def79d45:create

create or replace package halo.gom_annotations as 
/******************************************************************************
   NAME:       GOM_ANNOTATIONS
   PURPOSE:    Creation of seperate files for Annotation/Redaction. After NLP extraction, procedure insert annotations, 
                inserts the extracted text from NLP as annotations/redactions to PDF document
                If there are private dataelements, those will be redacted.
                Procedure get annotations fetches annotations from PDF inserted by procedure or by user on the Apryse.
                Procedure prepare online annotation is used to display PDF document using Apryse on side by side functionality.

   AUTHOR:     Dorian Habek

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/06/27  DH     1. Created this package
******************************************************************************/

    procedure gom_insert_annotations (
        p_instance_id number
    );

    procedure gom_get_annotations (
        p_instance_id number
    );

    procedure gom_prepare_online_annotation (
        l_document_id in number,
        l_url         out varchar2
    );

    procedure gom_create_file_for_annotation (
        p_instance_id number
    );

end gom_annotations;
/

