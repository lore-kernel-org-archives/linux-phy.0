Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB9F606A692
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFdSFLcB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GILJ4FmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fncz3yynO6bpZvUchlL7U0LwFtmRQpQ854Vj3irr9EE=; b=jFdSFLcBZBPfIJcPckwMYXBPr9
	eug7RwmMLSl5RR5fKtQlTX8iAJ9g0scBc65pmEuQgUaO+Rj5SfjW8c6MjkIqGgzdMNzrkAamsAXE6
	h7jxNa0jXZwWL7u5LhiyVBJo3anwLj4LiC8Db0MugeijQYfbAfVvfIljR1H3oXAZw/AUNIY6lttX3
	btaJsxBKogfa2X+NLzCo3f5u0PYGm2mTEIS0Hp0feKCocI1ncTR0ANT/Jl6F3u8g/qkK2UXxuFKjW
	Ozk68tYK0syOmTyI7oVRiDJ/d6mMvmsNMSNo7PVjAfqiK0XJRkBO2ClRtWpyAjJx2YCKxrZUluUU0
	M5fIjhkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBA-00000004GCh-0KPi;
	Mon, 30 Nov 2026 11:04:16 +0000
Received: from mail-ua1-x929.google.com ([2607:f8b0:4864:20::929])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzB7-00000004GC6-2sHV
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:15 +0000
Received: by mail-ua1-x929.google.com with SMTP id a1e0cc1a2514c-99075306daaso5118518241.3
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036650; x=1796641450; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gx4HIT/8Au/p5WbAI5fpq+k4fqAt/PP751PIlzU4XX0=;
        b=GILJ4FmK2M8q6Z83OAZN35ZqhpQLZgxX8X3Wa5jppQrgt+Yb1wLrnp9tvx9UrfRf3I
         jx7xH0kkmaMXGEYIQkXzmVyotbq5bXI923Djlk2VrCwztHp2kbEnHAsAiAxs4WH1nfhR
         adbv83p2Lpi2Vdt8puIUaNXkI4OiEW1tKr+eaY5V0syv47zQKlqmtZgjRDN8FHoQj85v
         rKHNnVG6Etp2z44jXqWJPjslEmKDccjoD3Z3xs66sV3J3dLazq8SgVA7YqprTjCZSzqn
         ZRnD7NbD3SS84N6vinagIu/PVlYWTnHBkbTQQ9TXtJdKnotFaWfZXL6/0gunl/2h3Txa
         CWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036650; x=1796641450;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gx4HIT/8Au/p5WbAI5fpq+k4fqAt/PP751PIlzU4XX0=;
        b=a2i9BI7dCuiSjYXY2bZhdmouxxnVfL8Zpt/FqNRpckERH0Y5EHcnZuAWq8NZpRMIeb
         lD1TebUl1Q4LZY03UbDg+Mo7qOloH71Fyo5g6JNv4Kj1OCWsQrCuTyULQpIlkNYrMUwl
         kV0uMPTa7V2Uhvg07/JpKfuFJl9RPkkPp23SxN1vBN22Mr6OcsajM9DfapBSeeCCObtU
         YPfYgIv03JXOLsfNiQx1xCGna13EkH7Lt8wxltv/simyLfbgosZY41VrqSD5LWDX2Eh8
         fQ5P0pmpCyYCwaqcIJqD1DVrRXgvvVgpJigdDqNaDuWfM+HZuWD++OytAhlvamcK0QSS
         9WMw==
X-Forwarded-Encrypted: i=1; AL+hErGTD3vjwWVFmm7HPzvbOt3FLx1HLQTvLcE9YLmgMEwLOTMk1RA7/j7qBpBzCEh3Qhl2NwhwmDWHNS4=@lists.infradead.org
X-Gm-Message-State: APuU4Z9HWDcFmuH7OBhlypNfsWUb/LZy+3LGJFxD+sf4uFOUhihIFZeO
	1mrgD2eYEfoqonAIAQgPyqkp7wVg9L/5h5N7K1BXbBOiAle2qDpjx+5k
X-Gm-Gg: AZFdTZd7Jyp7RH/s3Rd4WG5D3IzpAovoZ4k8W5tqz+O/in0JriAwKsjdtGtEnW13Yck
	h3DN3b45/6jKwzwW5Q96pQVcE1La4kf/qZFbuP72I1NK0sa3CN9+Xs+fdrepavb/r1FCYWVpIji
	ZMsCBiLJKBOPlXkPqN8uLeEi/jhHPk3lu0RoyC1hZGAtcbL8VH17SbDh1ehaYAwVOcCw69ITOnp
	kedZ/8Qk4bSaBhNHiQx+c1eNGqQkuVVRcN+WG3KdpxRRmrM9d6Auj10SQgHTuUQ25xk6dMZmkfm
	Ow7SwnCPHwMHd+JANvwbywIZ+p+m+WEXIKVLG2t/sC1HcfmNrad8rb9KyZ+WPI2OKhJUzXx3zBU
	znA/ahb8y6/bgkXBUJNUweQ36QPlVsiwmBUVqf2ccsEr05eUfwC8nfHEaiCV3N2oBOwNM41n1Y3
	vE3A/f5qhPfrKs3OZN8BF4FLebsUPFJFLv5gtK8fivjwmky0kZ8km5Z3X8DduisUOVSGaLRt7kX
	kIkCkiV5VASQvpW054tVoxDih1e/jJ9Wx2YhuNUzv7ovIlPQaMDB6YPTj5DTnmh+4E+ZFaTJAd0
	gNV+aflv0V3B44968f0mj9gEOgxis2RulWo=
X-Received: by 2002:a05:6122:78e:b0:5ea:e18b:32e3 with SMTP id 71dfb90a1353d-5ee8af747a9mr20318833e0c.15.1796036649871;
        Mon, 30 Nov 2026 03:04:09 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:09 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Subject: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
Date: Mon, 30 Nov 2026 08:02:42 -0300
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIANJXDWsC/x3NwQrCMAyA4VcZORtYpoTNVxEPcU01oF1tu1EYe
 3eLx+/y/ztkTaYZrt0OSTfLtoQGOnUwvyQ8Fc01w9APTESMG6F8V3sLyocnFOewesO8xrikgv4
 8To+55wuNDC0Sk3qr/8ENghYMWgvcj+MHWTLX1HoAAAA=
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2326;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=p2CVGN7T8TeFWwvpRfin5099B1JZmay8YQWFlA0iiBY=;
 b=wBXrk+lWgdDEi8yQnUZ/yyzcJFSa5R0FSPE1loDcN341nAaiK9Jp8GO9mpB7VMKWtr4dRMA3b
 L2241UQwqTQAKoNGKeE4McgmNvUqer7JgvYXhR9BO5vKabs5fmRg6n9
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030413_733397_2124C430 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciB0aGUgMTBHQkFTRS1SIG5ldHdvcmsg
cHJvdG9jb2wgb3ZlcgpYRkkgZm9yIHRoZSBUSSBKNzg0UzQgU29DIGZhbWlseS4gVGhlIEo3ODRT
NCBoYXMgYSBDUFNXOUcgd2l0aCBzdXBwb3J0CmZvciBVU1hHTUlJL1hGSSBvbiBwb3J0cyAxIGFu
ZCAyLgoKVGhlIHBhdGNoZXMgaW50cm9kdWNlIHRoZSBmb2xsb3dpbmcgY2hhbmdlczoKCiAtIFBh
dGNoIDE6IE1ha2UgcGh5LWdtaWktc2VsIGFjY2VwdCAxMEdCQVNFLVIgdXNpbmcgdGhlIHNoYXJl
ZAogICBVU1hHTUlJL1hGSSBlbmNvZGluZywgYW5kIGVuYWJsZSBpdCBmb3IgSjc4NFM0LgoKIC0g
UGF0Y2ggMjogQWR2ZXJ0aXNlIGFzeW1tZXRyaWMgcGF1c2Ugc3VwcG9ydCBmb3IgdGhlIENQU1cg
TUFDLCB0aGlzCiAgIGFwcGxpZXMgdG8gYWxsIENQU1cgaW5zdGFuY2VzLCBhbmQgYWxsb3dzIHBo
eWxpbmsgdG8gYnJpbmcgdXAgYSBsaW5rCiAgIHdoZW4gdGhlIFBIWSBpcyBjb25uZWN0ZWQgdG8g
YSBsb3dlci1zcGVlZCBsaW5rIHBhcnRuZXIuCgogLSBQYXRjaGVzIDPigJM0OiBBZGQgc3VwcG9y
dCBmb3IgMTBHQkFTRS1SIG9uIHRoZSBDUFNXIGRyaXZlciBhbmQgYWRkIGEKICAgUENTIGZvciAx
MEdCQVNFLVIgcG9ydHMsIHNvIHRoYXQgcGh5bGluayBjYW4gYnJpbmcgdXAgYSBsaW5rIHdoZW4K
ICAgcnVubmluZyBpbiBpbi1iYW5kIG1vZGUuIFRoZSBVU1hHTUlJIHBvcnRpb24gb2YgdGhlIGNv
ZGUgaXMgbGVmdAogICB1bmNoYW5nZWQuCgogLSBQYXRjaCA1OiBFbmFibGUgMTBHQkFTRS1SIGZv
ciB0aGUgSjc4NFM0LgoKUGF0Y2ggMSB0b3VjaGVzIHRoZSBUSSBnbWlpLXNlbCBQSFkgZHJpdmVy
LCB3aGlsZSB0aGUgcmVzdCBvZiB0aGUgc2VyaWVzCmlzIGZvciBuZXRkZXYuIFZpbm9kLCBpZiB5
b3UgYWNrIHRoZSBmaXJzdCBwYXRjaCwgY291bGQgaXQgZ28gdGhyb3VnaAp0aGUgbmV0LW5leHQg
dHJlZSB0byBzaW1wbGlmeSB0aGUgbWVyZ2UgcHJvY2Vzcz8KClRoaXMgc2VyaWVzIHdhcyB0ZXN0
ZWQgb24gYSBUb3JhZGV4IEFxdWlsYSBBTTY5IG1hdGVkIHdpdGggdGhlIExvdHVzCkNhcnJpZXIg
Qm9hcmQuIFRoZSBMb3R1cyBDYXJyaWVyIEJvYXJkIGhhcyBhbiBTRlArIGNhZ2UgdGhhdCBjb25u
ZWN0cyB0bwp0aGUgSjc4NFM0IENQU1cgcG9ydCAyLCBvbiBTRVJERVMyIGxhbmXCoDMuIEFuIFNG
UC0xMEctVCBjb3BwZXIgbW9kdWxlCihBUVIxMTNDIFBIWSkgd2FzIHBsdWdnZWQgaW50byB0aGUg
Y2FnZSwgYW5kIGNvbm5lY3RlZCB0byBhIDEwR2JpdC9zIGxpbmsKcGFydG5lci4KClRoZSBEZXZp
Y2UgVHJlZSBmb3IgdGhlIExvdHVzIENhcnJpZXIgQm9hcmQgd2l0aCB0aGUgQXF1aWxhIEFNNjkg
d2lsbApmb2xsb3cgaW4gYSBsYXRlciBwYXRjaCBzZXJpZXMgdG8gdGhlIFRJIHRyZWUuCgpTaWdu
ZWQtb2ZmLWJ5OiBMZW9uYXJkbyBDb3N0YSA8bGVvbmFyZG8uY29zdGFAdG9yYWRleC5jb20+Ci0t
LQpMZW9uYXJkbyBDb3N0YSAoNCk6CiAgICAgIHBoeTogdGk6IGdtaWktc2VsOiBBZGQgMTBHQkFT
RS1SIG1vZGUgZm9yIEo3ODRTNAogICAgICBuZXQ6IGV0aGVybmV0OiB0aTogYW02NS1jcHN3OiBB
ZGQgMTBHQkFTRS1SIHN1cHBvcnQKICAgICAgbmV0OiBldGhlcm5ldDogdGk6IGFtNjUtY3Bzdzog
QWRkIFBDUyBmb3IgMTBHQkFTRS1SIHBvcnRzCiAgICAgIG5ldDogZXRoZXJuZXQ6IHRpOiBhbTY1
LWNwc3c6IEVuYWJsZSAxMEdCQVNFLVIvWEZJIG1vZGUgZm9yIEo3ODRTNCBDUFNXOUcKCk1hdGhl
dXMgQmFyYm9zYSAoMSk6CiAgICAgIG5ldDogZXRoZXJuZXQ6IHRpOiBhbTY1LWNwc3c6IGFkdmVy
dGlzZSBhc3ltbWV0cmljIHBhdXNlIHN1cHBvcnQKCiBkcml2ZXJzL25ldC9ldGhlcm5ldC90aS9h
bTY1LWNwc3ctbnVzcy5jIHwgNzUgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIGRy
aXZlcnMvbmV0L2V0aGVybmV0L3RpL2FtNjUtY3Bzdy1udXNzLmggfCAgMiArCiBkcml2ZXJzL3Bo
eS90aS9waHktZ21paS1zZWwuYyAgICAgICAgICAgIHwgIDUgKystCiAzIGZpbGVzIGNoYW5nZWQs
IDc3IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCi0tLQpiYXNlLWNvbW1pdDogZTIwZjg4
YzRmMDhiYzlkYmEwOWM0OGRkYzk4MDYwMTVmNzlmYjIwYgpjaGFuZ2UtaWQ6IDIwMjYxMTE2LXYx
LWFxdWlsYS1hbTY5LWFkZC14Zmktc3VwcG9ydC1mMzg5YmMwNjQxODYKCkJlc3QgcmVnYXJkcywK
LS0gCkxlb25hcmRvIENvc3RhIDxsZW9uYXJkby5jb3N0YUB0b3JhZGV4LmNvbT4KCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
