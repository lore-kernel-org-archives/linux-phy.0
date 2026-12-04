Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17969606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 17:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEqdeFiR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eupru4bh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+glgtq6X2LiDOnSykzOhMsXeOpJMElHsl11Pqv1066E=; b=dEqdeFiRZxiWTbw0Rva09ORoeu
	3dUnAIEg1w0MuNfTskkAJ4DkqwR6aqZn3mUdIDvedQnETvTRby4LwKPvhO/7uSOE0aB9xXs+flCTk
	HHpE7BsDy+Of+hR3gfWLfZKch7r+3gFpFhHw+6q8YpiqGzQrEN58UhqyLVwS5deKLWG37fK3Gj3Eu
	klb2sCOzPRHiECe5cR8V+M1AfJKLZs4nRBUPsLRPCBRLhtt1MMuz3IvDP2zTjd7LMQHsX2y8YDRXb
	ngnOplV/tQ9yXZtDST6drLFiH6v2pTwklaCaP/4gvf7+yLLXr4Qmoy0Vj4/nXHuHY4RghmWNuzlkH
	mmlgDG0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXUb-000000016xx-0iOH;
	Fri, 04 Dec 2026 17:54:47 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTq-000000016iB-1lhq
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 17:54:02 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so8727855e9.3
        for <linux-phy@lists.infradead.org>; Fri, 04 Dec 2026 09:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406836; x=1797011636; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=Eupru4bhJ9sYDP2YHJdXu73reQE+mUCXNzzutF1nTR+t89F50OwN6tKmldyI+rOKg0
         oRmL9qtaMu73XzELTTB5PhPPtLAe6FtYJx38l0PtXrizkmp6NMqOpubOgREsuPHIBTKC
         ygcVBBnPBUtlC021idl2kro+kJ2U6Z0scO+qGiRQJ4cchDwJyZMk34GtLNWylOOnv7Pz
         kLp9M7DeQmxBaXuNMYcz8vFgE35ek+Z2pPeQTkn8VZSZrt+QhdQ6Z4N1ic69TVoQncnj
         KCqvt6XT2u0+Hu9GAW1ENHpk0ZwtIdbyiHwu3+APVs8ga5pl9axspA04O7HlDQa4r4vW
         odSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406836; x=1797011636;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=fHyIlulUwEwgWeU3QMMAk4H+OW9+sehzDByhlCWFSSIFEI0185I16srvocnyAuZBB+
         d3yJBNsl3GOUP0uJKZydxoo+H0PrVp7ada+h0j4Lk7L0fHF7uo68ELiOPwVpx/p1EFnK
         UtVEsGIF7h9TpB+XH6BdwD1olX3I0G0goqk91NrDfaUOTRh9VqG8qJATvDuagBQ7g3D9
         6roxNAQy3aGjzFVFV/TVJ76hed7jIQmbRYIP0ezHqww2v7KDgS4j9tnV2++5x1rXUOGD
         /dhppupIVxYSUWabNvPNunVWZN2iDchBjo9Z4YEmu9LuiAykTF611soMOvEftT3K9fZq
         p21g==
X-Forwarded-Encrypted: i=1; AL+hErGT3K6SaUbs1fSZdj1Arf1r60xmy74GeiVYGe+jxTDnWmHqamPOp8tG2Nqq2M13935HlpQA//PfStE=@lists.infradead.org
X-Gm-Message-State: APuU4Z9FDTR9Y+e9ldcN5HAIhBZy4zsPWG0V+nl4b+kThOOOhkAeIrZ4
	VY/wNgTrZAZBEfF4Xvm3Zjrx8mAORfzTX4H3WMLJTCaTJ5IQnW7LZzai
X-Gm-Gg: AZFdTZd6l4rk7Q83SW34zdhtKANdfDFOc12GhYAmoAn6YDspoShDDUSfddKeQ7tpEmm
	GwWoF96JXN7bB9a8Nphiky4h2Sa5zhV12EYgMjHkjKElEMy5s1p+zbtKfH2FkhM6Dt/BoNAgzix
	ldi89dW/tzDiO+0M3CI38bQiNmss5Q69jzSTk1vbdzEmlRO2SLMJno+92ChgFIAHYFb1Geqk8e0
	vQPHzezA1Voz0X835jNLbNlSeeGZlcEUpPa5Ds2zhspgVeYu8vg/hbEM4s91sYC/M6X8DufRIA3
	25MgcxYdOq+RyQ7o2IURuix9Bdr42UKyv/3ejSBHs17obFQ4sOH4tAwEEfqYcvAaCImCd2tENky
	8Ns8hImHX6yvivSqpv6mc6MKFNUigVZs26zO/IbHd/EdoU0FdDS+QB0n4Wqx/uNHy5BUBbmgm6T
	YR9rvMyY1t6JBKD4S5eLa/WeckF9mNlQdGa+xtp7ytluR3aFf/aG5sWkaB/PYzAhJ2b+7OTiUbr
	2o1A9txRKhsJSJMiDprva5AS4mBJhYseiSvW6R2pdKqD0P3Dvit2sRfdJD/XIjGA4gW1eB8WTgl
	u+aPJ9ixOFFmMAF2rdenthrQlJa5feRq+LEyL7//FCx9Lleq6JhsHOAlW3UbIRCHd8YFqMlDmFu
	JtZe4ETcs37pv/xDH8DGbtSlVnNIN
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr52877375e9.27.1796406835797;
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm183643395e9.9.2026.12.04.09.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Message-ID: <0543ee97f468f9f427b77cd33cddfbf7a9425fdc.camel@gmail.com>
Subject: Re: [PATCH v3 3/5] phy: exynos5-usbdrd: support Exynos7885 USB PHY
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Vinod Koul <vkoul@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	 <alim.akhtar@samsung.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, Umer
 Uddin	 <umer.uddin@mentallysanemainliners.org>, Krzysztof Kozlowski	
 <krzysztof.kozlowski@oss.qualcomm.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Date: Fri, 04 Dec 2026 18:53:54 +0100
In-Reply-To: <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
References: <20261125145458.2594179-1-virag.david003@gmail.com>
	 <20261125145458.2594179-4-virag.david003@gmail.com>
	 <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
User-Agent: Evolution 3.62.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095358_472913_70205952 
X-CRM114-Status: GOOD (  20.54  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RGVhciBQYXVsLAoKT24gVGh1LCAyMDI2LTEyLTAzIGF0IDEyOjU4ICswMTAwLCBQYXVsIE1lbnpl
bCB3cm90ZToKPiBEZWFyIERhdmlkLAo+IAo+IAo+IFRoYW5rIHlvdSBmb3IgeW91ciBwYXRjaC4K
PiAKPiBBbSAyNS4xMS4yNiB1bSAxNTo1NCBzY2hyaWViIERhdmlkIFZpcmFnOgo+ID4gVGhlIEV4
eW5vczc4ODUgU29DIGhhcyBhbiBFeHlub3MgVVNCIFBIWSB0aGF0IHRoZW9yZXRpY2FsbHkKPiA+
IHN1cHBvcnRzCj4gPiBVU0IzIFN1cGVyU3BlZWQsIGJ1dCBhbGwga25vd24gZGV2aWNlcyB1c2lu
ZyBpdCBvbmx5IGhhdmUgVVNCMiBhbmQKPiA+IHRoZQo+ID4gdmVuZG9yIGRyaXZlciBoYXMgVVNC
MyBmdW5jdGlvbiBzdHViYmVkIG91dCwgc28gd2UnbGwgb25seSBzdXBwb3J0Cj4gPiBVU0IyLgo+
ID4gCj4gPiBBcGFydCBmcm9tIHRoaXMgbXlzdGVyaXVzIFVTQjMgY2FwYWJpbGl0eSwgaXQncyB0
aGUgY2xvc2VzdCB0bwo+ID4gRXh5bm9zODUwCj4gCj4gbXlzdGVyaSpvKnVzCgpXb29wcywgd2ls
bCBmaXguCgo+IFsuLi5dCj4gPiArc3RhdGljIGNvbnN0IHN0cnVjdCBleHlub3M1X3VzYmRyZF9w
aHlfZHJ2ZGF0YQo+ID4gZXh5bm9zNzg4NV91c2JkcmRfcGh5ID0gewo+ID4gKwkucGh5X2NmZ8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCA9IHBoeV9jZmdfZXh5bm9zODUwLAo+ID4gKwku
cGh5X29wc8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCA9ICZleHlub3M4NTBfdXNiZHJk
X3BoeV9vcHMsCj4gCj4gYC5uX3BoeV9jZmdgIGlzIG1pc3NpbmcuIFNpbmNlIGNvbW1pdCBiYTY2
MThhMWU3YzAgKCJwaHk6IAo+IGV4eW5vczUtdXNiZHJkOiBVc2UgZHluYW1pYyBwaHlfY2ZnIHNp
emUgdG8gcHJldmVudCBPT0IgYWNjZXNzIiksIGluIAo+IExpbnVz4oCZIHRyZWUgc2luY2Ugdjcu
NC1yYzUsIHRoZSBkcml2ZXIgY3JlYXRlcyBgbl9waHlfY2ZnYCBQSFlzLCBzbwo+IHdpdGggCj4g
dGhpcyBlbnRyeSBpdCBjcmVhdGVzIG5vbmUsIGFuZCBgZXh5bm9zNV91c2JkcmRfcGh5X3hsYXRl
KClgIHdhcm5zCj4gYW5kIAo+IHJldHVybnMgLUVOT0RFViBmb3IgaW5kZXggMC4gVGhlIHNlcmll
cyBhcHBsaWVzIHRvIHN1Y2ggYSB0cmVlCj4gd2l0aG91dCBhIAo+IGNvbmZsaWN0LCBzbyB0aGUg
YmFzZSB1c2VkIGZvciB0aGUgVGVzdGVkLWJ5IHByb2JhYmx5IHByZWRhdGVzIHRoYXQKPiBjb21t
aXQuCj4gCj4gT24gYSBTYW1zdW5nIEdhbGF4eSBUYWIgQSAxMC4xICgyMDE5LCBXaS1GaSkgKFNN
LVQ1MTAsIEV4eW5vcyA3OTA0KSwgCj4gbmV4dC0yMDI2MTIwMiB3aXRoIHRoaXMgc2VyaWVzIGFu
ZCBVU0IgZW5hYmxlZCBsaWtlIG9uIGd0YTN4bGx0ZSwKPiBkd2MzIAo+IHByb2JlcyB3aXRob3V0
IGEgUEhZICh0cmFjZSBiZWxvdykuIEFkZGluZwo+IAo+IMKgwqDCoMKgwqDCoMKgwqAgLm5fcGh5
X2NmZ8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgID0gQVJSQVlfU0laRShwaHlfY2ZnX2V4eW5v
czg1MCksCj4gCj4gZml4ZXMgaXQ6IHRoZSBXQVJOIGlzIGdvbmUsIGFuZCBhIGNvbmZpZ2ZzIEFD
TSBnYWRnZXQgZW51bWVyYXRlcyBvbgo+IHRoZSAKPiBob3N0IGF0IGhpZ2ggc3BlZWQgKGFuIGlu
dGVyYWN0aXZlIHNoZWxsIG92ZXIgdHR5QUNNMCB3b3JrcykuCj4gCgpBaCwgcmlnaHQsIHRoYXQg
Z29lcyB0aHJvdWdoIHRoZSBsaW51eC1waHkgdHJlZSAodmtvdWwpLCBhbmQgdGhlIHVzYgpwYXJ0
IGdvZXMgdGhyb3VnaCBsaW51eC11c2IgKGdyZWdraCkgaWYgSSB1bmRlcnN0YW5kIGNvcnJlY3Rs
eSAoYW5kIGR0cwp0aHJvdWdoIEtyenlzenRvZidzIHRyZWUpLgpPaCB3ZWxsLCBJJ2xsIGhhdmUg
dG8gZmlndXJlIHRoaXMgb3V0LiBNYXliZSBJJ2xsIGhhdmUgdG8gc3BsaXQgdGhpcwppbnRvIDMg
cGF0Y2hzZXRzLCBvbmUgZm9yIHRoZSBEV0MzIGJpbmRpbmcsIG9uZSBmb3IgdGhlIFBIWSBzdHVm
Ziwgb25lCmZvciB0aGUgZHRzICh3aGljaCBtaWdodCBoYXZlIHRvIHdhaXQgYSBjeWNsZSkuCgpN
YWludGFpbmVyczogUGxlYXNlIGxldCBtZSBrbm93IGlmIHRoaXMgaXMgdGhlIGFwcHJvYWNoIEkg
c2hvdWxkIHRha2UKb3Igc29tZXRoaW5nIGVsc2UuCgpUaGFua3MgZm9yIHBvaW50aW5nIHRoaXMg
b3V0IQoKPiAKPiBbLi4uXQo+IFdpdGggdGhlIGNoYW5nZSBhYm92ZSBmZWVsIGZyZWUgdG8gYWRk
Ogo+IAo+IMKgwqDCoMKgIFRlc3RlZC1ieTogUGF1bCBNZW56ZWwgPHBtZW56ZWxAbW9sZ2VuLm1w
Zy5kZT4KPiAKPiAKPiBLaW5kIHJlZ2FyZHMsCj4gCj4gUGF1bAo+IApUaGFua3MKCkJlc3QgcmVn
YXJkcywKRGF2aWQKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
