create index halodb.idx_mpd_st_pharm_form_slc on
    halodb.mpd_st_pharm_form (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"34bfd01fa373cfb3094fdae342f06471d0c75386","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}