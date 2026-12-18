Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CED606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fyk/wZgd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l28t5oaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h0FP/knj6CWFhLNY9niiwqf/CJii566sKSzdUYJcwuE=; b=fyk/wZgdJOq6AIErOqQtMUjd5H
	MZ/OQ1admFo/ZnKEs+AIJUsvRqPc9AAvNlgWsJLwQvH4OajuF5YsdaTH5umD5tKP9uJcaKSQwzm8N
	RJz/COakJaX5zD2ncZqboeT6N2xSPPQptFc2t9J7sZWLY3HJ7umVmmxKqrkzYeveU/6Xw70PVXl7Q
	2hmIXQGG1I3iBudVg8YxKO/sUXlUBiyBR1Qy0WrF16SslC5EKJFbkLtlG2taX/TU/zGGFj/J8Diay
	JbugGHiHyVa8lFdUtkWdeBRZcW9UYedTCWhhJyKZJGJY70KqFpJpaxlTOXMId0FduRoMcIdYS6kc3
	wHwSnCPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXNK-00000002SBI-3uSg;
	Fri, 18 Dec 2026 12:47:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXNH-00000002SAg-3EUU
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:47:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D7C1B60F73;
	Fri, 18 Dec 2026 12:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0AB61F000D9;
	Fri, 18 Dec 2026 12:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598070;
	bh=qCftkFlYCK09D84ewOKWa/8sl0l4ECW+ZPUBR2QEW9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l28t5oaLmG9CosSUrihqy5f2H1KkMibYhnFzcODOlzG8uaGAIzVKjeh5Dre1Y0sc8
	 wDBfQZazs81kfTnjLqRJxDKbMfrMGQuZQCO2nhxFyGo6pDBxPjzMbFVIukB8PFQ0Gm
	 NHVjlo47yxv9aNt97d2Bu5rOw5XlRgvVfoHMCZxP6PqKcFgY6Epg9vqhkOkEe8YvSg
	 IYVftm/2UZ4kpv83cr3y/HiZmKUuOSeEq57gQbMST+fd1iAyvmUYC344NkRlMj/epW
	 zYsLQuANo9IsJ7P3DxL+LSMhjlYjx/hX9TTEzsOCmgoLCjZcAC6K9lamJue2IyFnFH
	 NqnT6BWrtUfQQ==
Message-ID: <sashiko-outbox-277665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:47:48 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGFybTY0OiBkdHM6IHFj
b206IFBNODAxMCB2ZGQtbDUtc3VwcGx5IGJlbG93IHZyZWdfbDVtXzJwOAogIG91dHB1dAotIFtN
ZWRpdW1dIGFybTY0OiBkdHM6IHFjb206IFBNNzU1MCB2ZGQtbDEtc3VwcGx5IG1heCBiZWxvdyB2
cmVnX2wxYiBtYXgKLSBbTWVkaXVtXSBhcm02NDogZHRzOiBxY29tOiBQTTg1NTBWUyBOTERPIHN1
cHBsaWVzIHdpcmVkIHRvIHZwaF9wd3IKLS0KCmNvbW1pdCA0ZWNkOWY5Y2VhZDMxMjA0OWQ2M2Y4
N2U1YTk1YTA5NDUzMTQ0NjZmCkF1dGhvcjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5v
MDIzMC5pbj4KCmFybTY0OiBkdHM6IHFjb206IEFkZCBPbmVQbHVzIE5vcmQgQ0UgNAoKVGhpcyBj
b21taXQgYWRkcyBpbml0aWFsIGRldmljZXRyZWUgc3VwcG9ydCBmb3IgdGhlIE9uZVBsdXMgTm9y
ZCBDRSA0CnNtYXJ0cGhvbmUgYmFzZWQgb24gdGhlIFF1YWxjb21tIENhbWFubyAoU003NTUwKSBT
b0MuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vY2FtYW5vLW9uZXBs
dXMtYmVuei5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vY2FtYW5vLW9uZXBsdXMtYmVu
ei5kdHMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjViYTc4
ODk2N2JmOGEKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9xY29t
L2NhbWFuby1vbmVwbHVzLWJlbnouZHRzCgpbIC4uLiBdCgo+ICsmYXBwc19yc2Mgewo+ICsJcmVn
dWxhdG9ycy0wIHsKPiArCQljb21wYXRpYmxlID0gInFjb20scG03NTUwLXJwbWgtcmVndWxhdG9y
cyI7CgpbIC4uLiBdCgo+ICsJCXZkZC1sMS1zdXBwbHkgPSA8JnZyZWdfczNiXzBwODg+OwoKWyAu
Li4gXQoKPiArCQl2cmVnX2wxYjogbGRvMSB7Cj4gKwkJCXJlZ3VsYXRvci1uYW1lID0gInZyZWdf
bDFiIjsKPiArCQkJcmVndWxhdG9yLW1pbi1taWNyb3ZvbHQgPSA8ODgwMDAwPjsKPiArCQkJcmVn
dWxhdG9yLW1heC1taWNyb3ZvbHQgPSA8MTIwMDAwMD47Cj4gKwkJCXJlZ3VsYXRvci1pbml0aWFs
LW1vZGUgPSA8UlBNSF9SRUdVTEFUT1JfTU9ERV9IUE0+Owo+ICsJCX07CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KU2hvdWxkIHZkZC1sMS1zdXBwbHkgcG9pbnQgdG8gYSBoaWdoZXItdm9sdGFnZSByYWls
LCBvciBpcyB2cmVnX2wxYidzCjEuMjBWIHVwcGVyIGJvdW5kIHRvbyBoaWdoPwoKdnJlZ19zM2Jf
MHA4OCBpcyBjYXBwZWQgYXQgMS4wNFYsIGFuZCBQTTc1NTAgbGRvMSBpcyBhIHBtaWM1X25sZG81
MTUKbGluZWFyIHN0ZXAtZG93biByZWd1bGF0b3IgdGhhdCBjYW5ub3Qgb3V0cHV0IDEuMjBWIGZy
b20gaXQuICBJZiBsZG8xIGlzCnBoeXNpY2FsbHkgZmVkIGJ5IHZyZWdfczJiXzFwMjUgb3IgdnJl
Z19zMWJfMXA4LCBlbmFibGluZyB2cmVnX2wxYiB3aWxsCnZvdGUgb24gdGhlIHdyb25nIHBhcmVu
dCByYWlsIGFuZCByaXNrIGJyb3dub3V0LgoKWyAuLi4gXQoKPiArCXJlZ3VsYXRvcnMtMSB7Cj4g
KwkJY29tcGF0aWJsZSA9ICJxY29tLHBtODU1MHZzLXJwbWgtcmVndWxhdG9ycyI7Cj4gKwkJdmRk
LXMxLXN1cHBseSA9IDwmdnBoX3B3cj47Cj4gKwo+ICsJCXZkZC1zMy1zdXBwbHkgPSA8JnZwaF9w
d3I+Owo+ICsJCXZkZC1zNC1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsJCXZkZC1zNi1zdXBwbHkg
PSA8JnZwaF9wd3I+Owo+ICsJCXZkZC1sMS1zdXBwbHkgPSA8JnZwaF9wd3I+Owo+ICsJCXFjb20s
cG1pYy1pZCA9ICJjIjsKClsgLi4uIF0KCj4gKwlyZWd1bGF0b3JzLTIgewo+ICsJCWNvbXBhdGli
bGUgPSAicWNvbSxwbTg1NTB2cy1ycG1oLXJlZ3VsYXRvcnMiOwo+ICsJCXZkZC1zMS1zdXBwbHkg
PSA8JnZwaF9wd3I+Owo+ICsKPiArCQl2ZGQtczMtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2
ZGQtczYtc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtbDEtc3VwcGx5ID0gPCZ2cGhfcHdy
PjsKPiArCQl2ZGQtbDItc3VwcGx5ID0gPCZ2cGhfcHdyPjsKPiArCQl2ZGQtbDMtc3VwcGx5ID0g
PCZ2cGhfcHdyPjsKPiArCQlxY29tLHBtaWMtaWQgPSAiZCI7CgpbU2V2ZXJpdHk6IE1lZGl1bV0K
QXJlIFBNODU1MFZTIGxkbzEsIGxkbzIsIGFuZCBsZG8zIHJlYWxseSBzdXBwbGllZCBkaXJlY3Rs
eSBieSB2cGhfcHdyCnJhdGhlciB0aGFuIGxvdy12b2x0YWdlIFNNUFMgcmFpbHM/CgpQTTg1NTBW
UyBsZG8xLWxkbzMgYXJlIGxvdy12b2x0YWdlIHBtaWM1X25sZG81MTUgTk1PUyBMRE9zLCBzdXBw
bGllZCBieQpTTVBTIHJhaWxzIG9uIG90aGVyIFBNODU1MFZTIGJvYXJkcy4gIEJlY2F1c2UgdWZz
X21lbV9oYyBhY3RpdmVseSB1c2VzCnZyZWdfbDJkIGFzIHZjY3Etc3VwcGx5LCBwb2ludGluZyB2
ZGQtbDItc3VwcGx5IHRvIGFsd2F5cy1vbiB2cGhfcHdyCnNraXBzIGVuYWJsZSB2b3RlcyBvbiB0
aGUgcmVhbCB1cHN0cmVhbSBTTVBTIGFuZCByaXNrcyBVRlMgVkNDUSBicm93bm91dC4KClsgLi4u
IF0KCj4gKwlyZWd1bGF0b3JzLTQgewo+ICsJCWNvbXBhdGlibGUgPSAicWNvbSxwbTgwMTAtcnBt
aC1yZWd1bGF0b3JzIjsKPiArCQl2ZGQtbDEtbDItc3VwcGx5ID0gPCZ2cmVnX3MxYl8xcDg+Owo+
ICsKPiArCQl2ZGQtbDMtbDQtc3VwcGx5ID0gPCZ2cmVnX2JvYjE+Owo+ICsJCXZkZC1sNS1zdXBw
bHkgPSA8JnZyZWdfczFiXzFwOD47Cj4gKwkJdmRkLWw2LXN1cHBseSA9IDwmdnJlZ19ib2IxPjsK
PiArCQl2ZGQtbDctc3VwcGx5ID0gPCZ2cmVnX2JvYjE+Owo+ICsJCXFjb20scG1pYy1pZCA9ICJt
IjsKClsgLi4uIF0KCj4gKwkJdnJlZ19sNW1fMnA4OiBsZG81IHsKPiArCQkJcmVndWxhdG9yLW5h
bWUgPSAidnJlZ19sNW1fMnA4IjsKPiArCQkJcmVndWxhdG9yLW1pbi1taWNyb3ZvbHQgPSA8Mjcw
MDAwMD47Cj4gKwkJCXJlZ3VsYXRvci1tYXgtbWljcm92b2x0ID0gPDI5MDAwMDA+Owo+ICsJCQly
ZWd1bGF0b3ItaW5pdGlhbC1tb2RlID0gPFJQTUhfUkVHVUxBVE9SX01PREVfSFBNPjsKPiArCQl9
OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB2ZGQtbDUtc3VwcGx5IHJlZmVyZW5jZSBhIGhp
Z2hlciByYWlsIHN1Y2ggYXMgdnJlZ19ib2IxLCBvciBkb2VzCnZyZWdfbDVtXzJwOCBoYXZlIGFu
IGluY29ycmVjdCB2b2x0YWdlIHJhbmdlPwoKdnJlZ19zMWJfMXA4IGlzIGNhcHBlZCBhdCAyLjA0
Viwgd2hpbGUgdnJlZ19sNW1fMnA4IHJlcXVlc3RzIDIuNzBWLTIuOTBWLgpQTTgwMTAgbGRvNSBp
cyBhIHBtaWM1X3BsZG81MDIgbGluZWFyIHN0ZXAtZG93biByZWd1bGF0b3IgdGhhdCBjYW5ub3QK
Ym9vc3QgYSAxLjgwVi0yLjA0ViBpbnB1dCwgYW5kIHZvdGluZyBvbiB0aGUgd3JvbmcgcGFyZW50
IHJpc2tzIGJyb3dub3V0CmlmIHRoZSByZWFsIHBhcmVudCByYWlsIGhhcyBubyBvdGhlciBhY3Rp
dmUgY29uc3VtZXJzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxOC1zbTc1NTAtc29jLWlkLXYxLXYzLTAtMzM5NzFmMTIxODM1
QGluZmVybm8wMjMwLmluP3BhcnQ9MjMKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4
LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
