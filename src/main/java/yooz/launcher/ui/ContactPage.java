package yooz.launcher.ui;

import javafx.geometry.Insets;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.layout.VBox;
import yooz.launcher.App;

import static yooz.launcher.ui.I18n.t;

/** Contact page: owner name and a button that opens the Bale channel. */
public class ContactPage extends VBox {
    private static final String LINK = "ble.ir/yoozcraft";

    public ContactPage() {
        super(14);
        getStyleClass().add("page");

        Label title = new Label(t("contact.title"));
        title.getStyleClass().add("page-title");

        Label owner = new Label(t("contact.owner"));
        owner.getStyleClass().add("section-title");
        Label link = new Label(LINK);
        link.setStyle("-fx-font-size: 14px;");
        Button open = new Button(t("contact.open"));
        open.getStyleClass().add("accent-btn");
        open.setOnAction(e -> App.openUrl("https://" + LINK));

        VBox card = new VBox(10, owner, link, open);
        card.getStyleClass().add("card");
        card.setPadding(new Insets(18));
        getChildren().addAll(title, card);
    }
}
