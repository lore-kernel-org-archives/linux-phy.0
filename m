Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99C6606A33D
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 21:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4hDHttfN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzg7YkiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G6CfNFqJNDL0K4QcCftvaFDln/6j+G0IM0+8CfmJgwI=; b=4hDHttfNFwhGYmxyoCX1AswjCK
	VqlT1JaTTq1e2RPtE3wuRJDpJMll4sTaRpx6g5elLWv81o21lUWsrZWAIA5KfvXV5mgfUuOjsaNIP
	Vtze5wBcoWggOxZRUsLn+CPyx4k+9l8JKIvudzzXyjowlisj39sZEfFgu7aehrZo0TTCXFiSGdXYS
	JFaR8xG/GV9XqbfMKEfadgSD9SoNft3LLH0qRe0hUPZ+pBIAIJ1hI0fVXvcaiAWouNpd61rkY314y
	n9m4ehj70692HZSa9RYFmDKfFbxvFaX+LkALuhVD7vQENScqFKUrS1kT6LNBFuwSYveG2mc6RK8Hy
	oQY86khQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIj-00000009GP3-22WX;
	Mon, 21 Dec 2026 21:52:13 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflIg-00000009GNN-1hql
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 21:52:11 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1aefd1bf74aso141904c88.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 13:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889930; x=1798494730; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=vzg7YkiIyHoJWdhI00+XEkGfVcaxJKHYlqkk8uFRQL0yn1IPDO5GvAgOaYAWzWxAGY
         pbvwghUAdWdEEPiCZ3cXr0y9Ubok/Xwxsz5PUEk4WiQ3M51R3ZI4qSevEpylE457pUZk
         BiAtRO8X9F9SckHe8V08FOMNuAC5BhmPanfWqzMwlv/gqWsfi17V91y8XSx8PCtukl9X
         weZ6jvTO2gaX6KxFIwF2Ee+IXDSkVlMUdR0uCTtz4xl4+YHAi84gt87dRVdkUN6b+WIM
         11AiP+Oxjx5HTMYYU6Dz7LxndPzUXg9iaQACQAxPlAdy6Z/OQuwx0Jtf1NUVJoAlSvEp
         dDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889930; x=1798494730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=PziFpMXQ1bVmvsnkw3ASHwPPnjN7Knvg873n9uPXfr7WEuJoRgGeI7THieNtr2U708
         foCKezZ+u6a4qQh4QQlUf1f00/KWFZ4gtgGlTnQ4Uu2ekiPzc04gmJwKl5i5ItVaZm5p
         aze+cZ17F1+JhBXgFRMRPkG2Osh3J2AtitJmUKD5opcuADHdtMRaJJ6AyQvXFZ5NgnD1
         /K2OWdNeqF6deBZCXKPrwsYNWBXalcVUhEdQ1gEffsaQX/W3VF3y27W0eKFXN+eemcTY
         VW67ywEY4QgkvBPgMdapzG+otMgS7nqPOGNHuxlk2CvKCeihBHgSMxE/oMmw7Unl3DGX
         zjcQ==
X-Forwarded-Encrypted: i=1; AL+hErFdVbszVFTUNxqr62DHBISOzFTf3ORkSHougBmjFBkXksUWUgfRbR6EXjSMbdFXUC2cpElS8/UGUEI=@lists.infradead.org
X-Gm-Message-State: AB4q+uF2NfUly8dlWi46UIJAcX+JnsA6kApeyoM7aZTIFAff97aQPhaH
	OJhhWcVV6HrL5A7bas0pGi5l5rPXrjW+TUWNTgnAPOeiym2gJOiz+9S5
X-Gm-Gg: AZFdTZcoILwcukIsSgxcihj/MgV1VrN154WZJBg2hNmkxPObatdKSmm+m30s/pDbA9a
	pwosRjpfJndm1+Ih30/EebBbXXb4Jhq8iRnhqpnQOTKnCIA8813OSnic97XBhhoNYOREDuyKi3K
	aFzkuy1BNYuQYL239Fw+/9Gz8BLxECGhfaRYlIWsTZU+5JJz/iVflbduZyKAHcOnMqSRGhZnwow
	902kdesHPJAxJCuh9Fks8xyegiw/U2P6H6wikuaAINJMTW/GV7pb8/dOXO9QtWXR69qvh6VlKBw
	wmr8+s8IEGyXMhd+TPrwR0Ns3n+w6fd/yYQyrposmCM+aYp06DCqjkLVLw81CUSuJ2I6bsSdhrp
	3FQJSC1ejuF5jAupvwyc5TlmKt3SrMcsZZvKpO5MpMCSmJ6s/g/D8hG7fE0wXEoa4pMAqC/EVjR
	iQP1J++DytFWf1FZQ7qYE7FMAKmwYgt/G7CAtbdaL/SnJxaWSqwJsNnkliYFiEkkbFHd7XqrZ5Y
	SzVmB+NlZUPv79CZJ4bSzwazEffclqfV2UWYn3egDYrf76GQyfsKgi0Xk1QG2OUdA0hwGDUXEWD
	uvMGs9FTDVhPQRSoWUMXVGPzb1dpKRBkTo59dRD3MIJO6znNuf1JR3bz36Je
X-Received: by 2002:a05:7022:b052:20b0:1b6:1327:be4f with SMTP id a92af1059eb24-1c8b80b669emr1347387c88.15.1797889929666;
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:05 +0300
Subject: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=VM93HH2t+Y1jF4XnpLTskujk8HKKI0SNwO3Nkis00qQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8dV6ltkrI1NOVwxra5JiWkp1aPw9BOK4gjh
 XQGyBDK0uKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI+gxAAl71+JpRhDHwddjgzZcwoJ/OmJ8/SyCy
 IRVfilwp3m1CO90Pm5YtVNdKmzNWsjjHl/js1DVbfvjgeDb8Nk2WWD3CbEptV2jaTdeoR8fT57f
 Qbefqz5nLiHIcSJQH4IrYma5gkiNYu4W0EUqwaNSk/nK8yyJICazZpsiL8aj+UEfy5ZawuiH5LY
 q+Uw/7MgJpejTU+5G6wOApjvG4IbGQ4yXcuujPgDYXw0OlQ3HE9gfSAzrgaMqE2Fh2fhxTgh2so
 Xrpwt/s2dveAvenNm9/iWMRyydYZB/T+bZXgrD1gsOu8CDYg6iZR1Wwie72+73+/rht8eEU06UL
 lmAFTXQ9cYOEstCpwJTaD4GyC4n7yBvwQTut2ITZrJRoGc2Y3120lc4F3Iwf5L/HXgdYYIOFGYc
 HYhPShTYVSvvH5e/lJlVuzX+DKA+NJquvmqqLLf4lfZJy23WtykJdDdtCvTg7ZK49aIwyuS+A20
 k0SmFtPvipuD4Ftm52SXGQxKQiNPTAPAjhxAWeT0FlX6n+oFGBovMfC9hcF3G2N/4mJgim5NFki
 bU+nlX4Tq99NvWdexD4fP8o0Z5AlTX9A4fY8jyKm/MY5ygLKH8SVWo5H8Mc3ubH2SM0NOJ4N/TT
 tz5yaHGJvjxfuiHZM29BTWQR7+hpzRUojYqty47LsyTnokYA+CBc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135210_514985_8BE5F37F 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBhZGRzIHRoZSBzb2NzeXMgc3lzY29uIHRoYXQgcHJvdmlkZXMgdGhlIHBvd2VyIGNvbnRy
b2wgZm9yIHRoZQpjb250cm9sbGVyIGFuZCB0aGUgZHdjMiBjb250cm9sbGVyIGl0c2VsZi4KCk9u
IGFsbCBib2FyZHMgSSBoYXZlIHNlZW4gc28gZmFyIHRoZSBVU0IgY29ubmVjdG9yIGNhbiBvbmx5
IG9wZXJhdGUgaW4KcGVyaXBoZXJhbCBtb2RlIC0gaW5jbHVkaW5nIG9uZSBkZXZpY2UgdGhhdCBh
Y3R1YWxseSBoYXMgYSBVU0IgQQpjb25uZWN0b3IuIERXQzIgYW5kIHRoZSBQSFkgY2FuIGJlIHBy
b2dyYW1tZWQgaW50byBob3N0IG1vZGUsIGJ1dCB0aGVyZQppcyBubyBWQlVTIHBvd2VyIHN1cHBs
eS4KClNpZ25lZC1vZmYtYnk6IFN0ZWZhbiBEw7ZzaW5nZXIgPHN0ZWZhbmRvZXNpbmdlckBnbWFp
bC5jb20+Ci0tLQogYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMuZHRzaSB8IDIzICsr
KysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKQoK
ZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kgYi9hcmNo
L2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5kdHNpCmluZGV4IGViYWMzY2QxMzdkZi4uMmZj
ODg4YjEwMDA2IDEwMDY0NAotLS0gYS9hcmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5k
dHNpCisrKyBiL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kKQEAgLTUsNiAr
NSw4IEBACiAKICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9jbG9jay96dGUsengyOTc1MjB2My1jbGsu
aD4KICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9pbnRlcnJ1cHQtY29udHJvbGxlci9hcm0tZ2ljLmg+
CisjaW5jbHVkZSA8ZHQtYmluZGluZ3MvcGh5L3p0ZSx6eDI5NzUyMHYzLXRvcGNybS5oPgorI2lu
Y2x1ZGUgPGR0LWJpbmRpbmdzL3Bvd2VyL3p0ZSx6eDI5NzUyMHYzLXNvY3N5cy5oPgogI2luY2x1
ZGUgPGR0LWJpbmRpbmdzL3Jlc2V0L3p0ZSx6eDI5NzUyMHYzLXJlc2V0Lmg+CiAKIC8gewpAQCAt
MTExLDYgKzExMywxMyBAQCByZWJvb3QgewogCQkJfTsKIAkJfTsKIAorCQlzb2NzeXM6IHN5c2Nv
bkAxNDAwMDAgeworCQkJY29tcGF0aWJsZSA9ICJ6dGUsengyOTc1MjB2My1zb2NzeXMiLCAic3lz
Y29uIjsKKwkJCXJlZyA9IDwweDAwMTQwMDAwIDB4NDAwPjsKKwkJCSNwb3dlci1kb21haW4tY2Vs
bHMgPSA8MT47CisJCQkjcmVzZXQtY2VsbHMgPSA8MT47CisJCX07CisKIAkJbWF0cml4Y3JtOiBj
bG9jay1jb250cm9sbGVyQDEzMDYwMDAgewogCQkJY29tcGF0aWJsZSA9ICJ6dGUsengyOTc1MjB2
My1tYXRyaXhjcm0iOwogCQkJcmVnID0gPDB4MDEzMDYwMDAgMHg0MDA+OwpAQCAtMTc2LDUgKzE4
NSwxOSBAQCB1YXJ0Mjogc2VyaWFsQDE0MGQwMDAgewogCiAJCQlzdGF0dXMgPSAiZGlzYWJsZWQi
OwogCQl9OworCisJCXVzYkAxNTAwMDAwIHsKKwkJCWNvbXBhdGlibGUgPSAic25wcyxkd2MyIjsK
KwkJCXJlZyA9IDwweDAxNTAwMDAwIDB4NDAwMDA+OworCQkJaW50ZXJydXB0cyA9IDxHSUNfU1BJ
IDQxIElSUV9UWVBFX0xFVkVMX0hJR0g+OworCQkJY2xvY2tzID0gPCZ0b3Bjcm0gWlgyOTc1MjBW
M19VU0JfV0NMSz4sIDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1BDTEs+OworCQkJY2xvY2stbmFt
ZXMgPSAib3RnIiwgInV0bWkiOworCQkJZHJfbW9kZSA9ICJwZXJpcGhlcmFsIjsKKwkJCXJlc2V0
cyA9IDwmdG9wY3JtIFpYMjk3NTIwVjNfVVNCX1JFU0VUPjsKKwkJCXJlc2V0LW5hbWVzID0gImR3
YzIiOworCQkJcG93ZXItZG9tYWlucyA9IDwmc29jc3lzIFpYMjk3NTIwVjNfUERfVVNCPjsKKwkJ
CXBoeXMgPSA8JnRvcGNybSBaWDI5NzUyMFYzX1VTQl9QSFk+OworCQkJcGh5LW5hbWVzID0gInVz
YjItcGh5IjsKKwkJfTsKIAl9OwogfTsKCi0tIAoyLjU2LjEKCgotLSAKbGludXgtcGh5IG1haWxp
bmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
