Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57822606A33C
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zpQdLa4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pyntfvhe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Zwx3S7iZH2GTgEKk0AUVXNep61w1ArYghcyRQz4q/U=; b=4zpQdLa4mO1ng4SUPdwAK8ieWM
	yvYpLElobYxAgRfOIYIrYSTIdyMTprzI/g9BJmGN1/8+PmPIFzTYDCvPz5EQ5v1BnDP2pH0oHLOWK
	+UyLJ5MPDFhiZKrQ1lBjyIfe/T2Rs7BmI6ue6iKrlYt2pk1F3QNqaZmSkB4i2cTPph7g/n9+VJ80w
	QIzeB7cz8gEXnD4b62ktvD08zBo8VWaP/WaCkSLVHkCja7Dkz07HGPvlsyBKaxz7dOMVcLvNckthS
	aanlbWF1qEtrvgWiapZkZB7G/iRme9uoA/NI6pvnrP72QtoMIpoZQ8TUhWh9DpQzE+ssSG6A3WU8q
	muNBQ0Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfHX-0000000FYE0-0SP6;
	Thu, 10 Dec 2026 14:38:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfHV-0000000FYDq-0clP
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:38:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69874629CA;
	Thu, 10 Dec 2026 14:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167BF1F00936;
	Thu, 10 Dec 2026 14:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913480;
	bh=zdUmCarRtmdW8AHJCPDKEPLK6yS00AZD6krYyH5G1qA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pyntfvhe+UepHcQ2gNJATTC4VSAiAUQpviJ2o4dTVi358COIiGisGi9z7MsoNYl6S
	 GAJmICzigLlA2Ikker/oW9LgAiPPBl6Z7K1e06Y9hS9ADgVJvhlunqfkyWcjjyRUOR
	 LokOTfnErJJiYqhD3ba9AOvqBB4pnPSNfjUVrT9Ul5poOB4MdKf4ch5rD9UBuBzQ9y
	 eL00TUtolm1hvW8u8h2xKby/mQmxYIbVSlpoIC1JYdAXyfciLAcuqw2JahRasrXTJM
	 7SATbjU5/uTsrKyuDwqg9i1NigIDgu8ufkd5AWYJBnAJqunlIKJOkGyccUJG/6JGTx
	 pzxDh8miUvqhg==
Message-ID: <sashiko-outbox-261318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
To: "Stanislav Aleksandrov" <lightofmysoul@gmail.com>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Radu
 Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <wesley.cheng@oss.qualcomm.com>, "Vinod Koul" <vkoul@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam" <mani@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, olteanv@gmail.com
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:37:58 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogcWNvbTog
aGFsbGlkYXk6IHVuZG9jdW1lbnRlZCBxY29tLGhhbGxpZGF5LXRzZW5zCiAgY29tcGF0aWJsZQot
LQoKY29tbWl0IDI0NTBhODQ4ZTZlYzk1NGZiMzE0YmQ2NTgyN2Q3NDkwZDllOTU4NzEKQXV0aG9y
OiBTdGFuaXNsYXYgQWxla3NhbmRyb3YgPGxpZ2h0b2ZteXNvdWxAZ21haWwuY29tPgoKYXJtNjQ6
IGR0czogcWNvbTogQWRkIGluaXRpYWwgSGFsbGlkYXkgZHRzaQoKVGhpcyBjb21taXQgYWRkcyB0
aGUgaW5pdGlhbCBiYXNlIGRldmljZXRyZWUgKGhhbGxpZGF5LmR0c2kpIGZvciB0aGUgUXVhbGNv
bW0KSGFsbGlkYXkgU29DIChTWFIyMjUwUCAvIFNuYXBkcmFnb24gWFIyKyBHZW4gMiksIGRlc2Ny
aWJpbmcgQ1BVcywgR0lDLCBQREMsCnRpbWVycywgU0NNLCBTTUVNLCBSUE1oLCBUTE1NLCBHQ0Ms
IFNQTUksIFNNTVUsIFVTQiwgVUZTLCBUU0VOUywgYW5kIHRoZXJtYWwKem9uZXMuCgo+IGRpZmYg
LS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vaGFsbGlkYXkuZHRzaSBiL2FyY2gvYXJt
NjQvYm9vdC9kdHMvcWNvbS9oYWxsaWRheS5kdHNpCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBp
bmRleCAwMDAwMDAwMDAwMDAwLi5hMzIwN2MwYzhkNGIyCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBi
L2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9oYWxsaWRheS5kdHNpCgpbIC4uLiBdCgo+ICsJCXRz
ZW5zMDogdGhlcm1hbC1zZW5zb3JAYzI2MzAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxo
YWxsaWRheS10c2VucyIsICJxY29tLHRzZW5zLXYyIjsKPiArCQkJcmVnID0gPDB4MCAweDBjMjYz
MDAwIDB4MCAweDEwMDA+LAo+ICsJCQkgICAgICA8MHgwIDB4MGMyMjIwMDAgMHgwIDB4MTAwMD47
Cj4gKwkJCWludGVycnVwdHMgPSA8R0lDX1NQSSA1MDYgSVJRX1RZUEVfTEVWRUxfSElHSD4sCj4g
KwkJCQkgICAgIDxHSUNfU1BJIDUwOCBJUlFfVFlQRV9MRVZFTF9ISUdIPjsKPiArCQkJaW50ZXJy
dXB0LW5hbWVzID0gInVwbG93IiwKPiArCQkJCQkgICJjcml0aWNhbCI7Cj4gKwkJCSN0aGVybWFs
LXNlbnNvci1jZWxscyA9IDwxPjsKPiArCQkJI3Fjb20sc2Vuc29ycyA9IDwxNj47Cj4gKwkJfTsK
PiArCj4gKwkJdHNlbnMxOiB0aGVybWFsLXNlbnNvckBjMjY1MDAwIHsKPiArCQkJY29tcGF0aWJs
ZSA9ICJxY29tLGhhbGxpZGF5LXRzZW5zIiwgInFjb20sdHNlbnMtdjIiOwo+ICsJCQlyZWcgPSA8
MHgwIDB4MGMyNjUwMDAgMHgwIDB4MTAwMD4sCj4gKwkJCSAgICAgIDwweDAgMHgwYzIyMzAwMCAw
eDAgMHgxMDAwPjsKPiArCQkJaW50ZXJydXB0cyA9IDxHSUNfU1BJIDUwNyBJUlFfVFlQRV9MRVZF
TF9ISUdIPiwKPiArCQkJCSAgICAgPEdJQ19TUEkgNTA5IElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+
ICsJCQlpbnRlcnJ1cHQtbmFtZXMgPSAidXBsb3ciLAo+ICsJCQkJCSAgImNyaXRpY2FsIjsKPiAr
CQkJI3RoZXJtYWwtc2Vuc29yLWNlbGxzID0gPDE+Owo+ICsJCQkjcWNvbSxzZW5zb3JzID0gPDE1
PjsKPiArCQl9OwoKW1NldmVyaXR5OiBMb3ddCklzICJxY29tLGhhbGxpZGF5LXRzZW5zIiBtaXNz
aW5nIGZyb20KRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3RoZXJtYWwvcWNvbS10
c2Vucy55YW1sPwoKVGhlIHYyIFRTRU5TIGNvbXBhdGlibGUgZW51bSBpbiBxY29tLXRzZW5zLnlh
bWwgZG9lcyBub3QgbGlzdApxY29tLGhhbGxpZGF5LXRzZW5zLCBzbyBtYWtlIGR0YnNfY2hlY2sg
ZmFpbHMgc2NoZW1hIHZhbGlkYXRpb24gZm9yIGJvdGgKdHNlbnMwIGFuZCB0c2VuczEuICBBIGJp
bmRpbmcgdXBkYXRlIGFkZGluZyBxY29tLGhhbGxpZGF5LXRzZW5zIHRvCnFjb20tdHNlbnMueWFt
bCB3b3VsZCByZXNvbHZlIHRoaXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEwLWhhbGxpZGF5LWR0cy12NS0wLTQzY2RkNWI2
OTVkZEBnbWFpbC5jb20/cGFydD05CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1w
aHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1waHkK
