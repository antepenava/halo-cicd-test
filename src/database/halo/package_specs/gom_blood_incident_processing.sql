create or replace package halo.gom_blood_incident_processing is
/******************************************************************************
   NAME:       GOM_BLOOD_INCIDENT_PROCESSING
   PURPOSE:    Import Haemovigilance Incidents
   AUTHOR:     Hitesh Bhojwani (initial author)

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2025-07-08  JD         HLP-13780 MHRA Bloods Backport
******************************************************************************/
    function get_codelist_id (
        p_ref_id       in number,
        p_decode_value in varchar2
    ) return number;

    function split_n_get_comma_sep_codelist (
        p_ref_id        in number,
        p_source_string in varchar2,
        p_delimiter     in varchar2 default ','
    ) return varchar2;

    procedure gom_insert_blood_incident_data (
        p_json_text       in clob,
        p_incident_number in varchar2
    );
   --p_batch_id                  IN    NUMBER

    procedure gom_incident_start_processing (
        p_json_text         in clob,
        p_master_id         out number,
        p_batch_status      out clob,
        p_attachment_status out clob
    );

    procedure gom_blood_incident_post_mig;

    function generate_halo_json (
        p_master_id        in number,
        p_current_revision in number
    ) return clob;

end;
/


-- sqlcl_snapshot {"hash":"1ea464e6341f84041080ebc39ea59de3d30f0223","type":"PACKAGE_SPEC","name":"GOM_BLOOD_INCIDENT_PROCESSING","schemaName":"HALO","sxml":""}