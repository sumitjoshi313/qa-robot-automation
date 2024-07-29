*** Variables ***

# Adding Notes To Event
${Notes_Button_Action_List}             xpath=//button[@id="btn-list-action-comments"]
${Notes_Textarea}                       xpath=//textarea[@id="txt-add-incident-preview-comment"]
${Notes_Send_Button}                    xpath=//button[@id="btn-incident-preview-comment"]
${View_Button_Action_List}              xpath=//button[@id="btn-list-action-view"]
${Notes_Icon_On_Event}                  xpath=//div[@id="btn-rightbar-comments"]
${Event_Timeline_Icon}                  xpath=//div[@id="btn-rightbar-timeline"]
${EVENTS_MODULE}                        id=navbar-Events
${Edit_Button_Action_List}              xpath=//button[@id="btn-list-action-edit"]
${Reference_Id}                         xpath=//div[@comp-id="7077"]
${Notes_Id}                             xpath=//*[@id="comment-tab"]
${Notes_Slideout_Close_Button}          id=btn-right-panel-close
${Notes_Added_On}                       xpath=//span[@class="comments-text ng-star-inserted"]
${Notes_Text_Added}                     xpath=//div[@class="comment-list ng-star-inserted"]/span
