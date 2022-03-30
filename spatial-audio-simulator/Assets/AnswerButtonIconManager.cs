using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

public class AnswerButtonIconManager : MonoBehaviour
{

    public Sprite[] actorIcons;

    // Start is called before the first frame update
    void Start()
    {
      
    }

    // Update is called once per frame
    void Update()
    {

    }

    public void UpdateIcons()
    {
        foreach (Transform answerToggle in transform)
        {
            foreach (Transform children in answerToggle)
            {
                if (children.gameObject.name == "Icon")
                {
                    // Got the icon here, now do stuff
                    Text nameText = answerToggle.GetComponentInChildren<Text>();
                    string name = nameText.text;
                    Sprite icon = GetIcon(name);
                    if (icon != null)
                    {
                        // ok we gottem. change icon and lower text position
                        children.gameObject.GetComponent<Image>().sprite = icon;
                        children.gameObject.GetComponent<Image>().enabled = true;
                        SetTop(nameText.transform.GetComponent<RectTransform>(), -60);

                    }
                    else
                    {
                        children.gameObject.GetComponent<Image>().enabled = false;
                        SetTop(nameText.transform.GetComponent<RectTransform>(), 0);
                    }
                }
            }
        }

    }

    public List<string> IconNames()
    {
        List<string> names = new List<string>();

        foreach (Sprite s in actorIcons){
            names.Add(s.name);
        }

        return names;
    }

    public Sprite GetIcon(string name)
    {
        foreach (Sprite s in actorIcons){
            if (name == s.name) return s;
        }
        return null;
    }


    public void SetTop(RectTransform t, float top){
        t.offsetMax = new Vector2(t.offsetMax.x, top);
    }

    [ContextMenu("Make Top Small")]
    public void DebugSetTopSmall(){
        foreach (Transform answerToggle in transform)
        {
            foreach (Transform children in answerToggle)
            {
                if (children.gameObject.name == "Icon")
                {
                    // Got the icon here, now do stuff
                    Text nameText = answerToggle.GetComponentInChildren<Text>();
                    SetTop(nameText.transform.GetComponent<RectTransform>(), -60);

                }
            }
        }

    }

    [ContextMenu("Make Top Large")]
    public void DebugSetTopLarge(){
        foreach (Transform answerToggle in transform)
        {
            foreach (Transform children in answerToggle)
            {
                if (children.gameObject.name == "Icon")
                {
                    // Got the icon here, now do stuff
                    Text nameText = answerToggle.GetComponentInChildren<Text>();
                    SetTop(nameText.transform.GetComponent<RectTransform>(), 0);

                }
            }
        }
    }

}
