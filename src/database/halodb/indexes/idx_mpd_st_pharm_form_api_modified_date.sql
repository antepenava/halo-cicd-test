create index halodb.idx_mpd_st_pharm_form_api_modified_date on
    halodb.mpd_st_pharm_form (
        api_modified_date
    );


-- sqlcl_snapshot {"hash":"1d0d54c04a42032a9106ac404eab30c96bd3bab4","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_API_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_API_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>API_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}