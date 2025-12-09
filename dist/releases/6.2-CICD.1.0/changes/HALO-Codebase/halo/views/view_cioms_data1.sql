-- liquibase formatted sql
-- changeset HALO:1764329027170 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_cioms_data1.sql
-- sqlcl_snapshot src/database/halo/views/view_cioms_data1.sql:null:3c59dfcb89cb6f2a93ffccc6f914a6fc0013c513:create

create or replace force editionable view halo.view_cioms_data1 (
    json,
    master_id
) as
    select
            json_object(
                'AGE' value age,
                'CASEIDENTIFIER' value caseidentifier,
                'CLINICAL' value ' ',
                'CONCOMINFO' value ' ',
                'CONGENITAL' value congenital,
                        'CONMEDS' value ' ',
                'COUNTRY' value country,
                'DATEMANUFACTURER' value datemanufacturer,
                'DATETODAY' value datetoday,
                'DDDOB' value ' ',
                        'DDONSET' value ddonset,
                'DIAGNOSIS' value diagnosis,
                'DISABILITY' value disability,
                'DOSAGE' value ' ',
                'DOSDURS' value ' ',
                        'DOSEDATES' value ' ',
                'DRUGS' value ' ',
                'GK9I4' value gk9i4,
                'HEALTHPROFESSIONAL' value healthprofessional,
                'HISTORIES1' value histories1,
                        'HOSPITALIZATION' value hospitalization,
                'INDICATIONS' value ' ',
                'LABDATA' value ' ',
                'LABTEST' value ' ',
                'LIFETHREATENING' value lifethreatening,
                        'LITERATURE' value literature,
                'LITINFO' value litinfo,
                'MMDOB' value ' ',
                'MMONSET' value mmonset,
                'OTHER' value other,
                        'PATIENTDIED' value patientdied,
                'PATIENTINITIALS' value patientinitials,
                'REACTIONS' value ' ',
                'REPORTERINFO' value reporterinfo,
                'REPORTFOLLOWUP' value reportfollowup,
                        'REPORTINITIAL' value reportinitial,
                'ROUTES' value ' ',
                'SEX' value sex,
                'STUDY' value study,
                'SUSPECTDRUGCAUSALITY' value ' ',
                        'SUSPECTINFO' value ' ',
                'YYDOB' value ' ',
                'YYONSET' value yyonset
            )
        json,
            master_id
    from
        (
            select
                master_id,
                age,
                caseidentifier,
--            clinical,
--            concominfo,
                congenital,
--            conmeds,
                country,
                datemanufacturer,
                datetoday,
--            dddob,
                ddonset,
                diagnosis,
                disability,
--            dosage,
--            dosdurs,
--            dosedates,
--            drugs,
                gk9i4,
                healthprofessional,
                histories1,
                hospitalization,
--            indications,
--            labdata,
--            labtest,
                lifethreatening,
                literature,
                litinfo,
--            mmdob,
                mmonset,
                other,
                patientdied,
                patientinitials,
--            reactions,
                reporterinfo,
                reportfollowup,
                reportinitial,
--            routes,
                sex,
                study,
--            suspectdrugcausality,
--            suspectinfo,
--            yydob,
                yyonset
            from
                view_cioms_template
--        WHERE
--            master_id = 
--            decode(gom_get_parent_record_id( v('P119_MASTER_ID')),
--                               NULL,
--                                v('P119_MASTER_ID'),
--                               gom_get_parent_record_id( v('P119_MASTER_ID')))
        );

