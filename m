Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FAD606A32E
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4YqgXWL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGoaZ6RB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=74WvokN4w7S3g7FKMVookb+h1tjcELYZ64+XAqTNBTc=; b=Q4YqgXWLnBlqq2Iin5xyNYkyLT
	QHKL1Mo7dRx36OG+iA2fAxNcrXnXbqhclThiogqio0sU01x/uFuaSjZVJNo4s9+bevMO+vT9FlsZi
	dfwURuFWR6i8lf1FDLw97HUDGn5tyzJ1mjxDhBQ6EAMqZQIDnnGvgOwrAKLkjF4UPdZFFc+Sla//f
	2DHJEaa3aPoH1kmAMuhcY+fG/c6FzQTubJLhEQeoVZPaA/M8mEsB2vHv63QI+dhAbY74YdjdlRH20
	pcy15u3SqnWtEUOy7XmFzPQEJGjybx6XsFEtCXlexrBCy/Dgdf2KsG3t029PdWrntwdEzNGI265+t
	DfsMc6vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgwO-00000004bSP-1oBB;
	Sun, 13 Dec 2026 10:36:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgwM-00000004bSF-3Yvy
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:36:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4865C41362;
	Sun, 13 Dec 2026 10:36:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39F81F00936;
	Sun, 13 Dec 2026 10:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158186;
	bh=e4Dfk3LxtdFIn9YeMnPeHX8RDH2EUFGstUo4/v1sRQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGoaZ6RBfi0WKtSvP2tI6yi8IDheUF2B0c+7xNlIQn337DM22zNrfqPZBRxjkaZAj
	 xscc/l8toEYFJUCv/MoKUldXVZgHIjWfPBAf6LWFokiHMNZ4ZbnFq3l+klLwsi0enD
	 rvvf+b/2tnuhSSwQGQR8nPEYX4YwyfKv8CUFvzky38aNZDHLXgVSB0RFPvuUNunvGZ
	 9fcA6iqilEqK8QVQZhXGZ1blBooVJa4sYDjo3u8bEGBr/bwOvmW8ddQw0s56HqAn18
	 snXTV6SHKH05HdbdlM8jyWwiAA5jJ2JnrDKPjn1ricrxDS9YpIGYJTA9SJDQspB58b
	 bK/1rVZmq7Bgg==
Message-ID: <sashiko-outbox-266639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] arm64: dts: qcom: sc8180x: Use the x1 PHY layout
 for PCIe0
To: "Roman Linev" <admin@mswin.me>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213102620.872440-1-admin@mswin.me>
References: <20261213102620.872440-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:36:25 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogcWNv
bTogYmFyZSBTTTgxNTAgY29tcGF0aWJsZSBvbWl0cyBTb0MgSUQgYW5kCiAgc3dhcHMgUEhZIHR1
bmluZwotLQoKY29tbWl0IDI5Y2JmYjEzYmYyNDU0OTJhOGFjMzZhMGVhMjUwNjI0NDQ0ZDI5M2EK
QXV0aG9yOiBSb21hbiBMaW5ldiA8YWRtaW5AbXN3aW4ubWU+Cgphcm02NDogZHRzOiBxY29tOiBz
YzgxODB4OiBVc2UgdGhlIHgxIFBIWSBsYXlvdXQgZm9yIFBDSWUwCgpUaGlzIGNvbW1pdCBjaGFu
Z2VzIFBDSWUwIG9uIFNDODE4MFggdG8gdXNlIGEgc2luZ2xlIGxhbmUgYW5kIHN3aXRjaGVzIGl0
cwpQSFkgbm9kZSB0byB0aGUgU004MTUwIEdlbjMgeDEgUU1QIFBDSWUgUEhZIGNvbXBhdGlibGUu
CgpMaW5rOiBodHRwczovL2dpdGh1Yi5jb20veWhudS9vcDd0L2Jsb2IvNjExZjVmODY0MDQ0MWVi
M2E5ZGE4NDA5MDE3Zjk2ZDViODQ0NDNiYi9ibHU3dC9vcDctcjcwL2FyY2gvYXJtNjQvYm9vdC9k
dHMvcWNvbS9zYTgxOTVwLXBjaWUuZHRzaSNMMTc1LUwxODMKCj4gZGlmZiAtLWdpdCBhL2FyY2gv
YXJtNjQvYm9vdC9kdHMvcWNvbS9zYzgxODB4LmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fj
b20vc2M4MTgweC5kdHNpCj4gaW5kZXggYmJkY2E3ZDBlNGU0Zi4uMDM5NmJhNjE1YzA2OCAxMDA2
NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vc2M4MTgweC5kdHNpCj4gKysrIGIv
YXJjaC9hcm02NC9ib290L2R0cy9xY29tL3NjODE4MHguZHRzaQoKWyAuLi4gXQoKPiBAQCAtMTgw
Niw3ICsxODA2LDcgQEAgcGNpZTBfcG9ydDA6IHBjaWVAMCB7Cj4gIAkJfTsKPiAgCj4gIAkJcGNp
ZTBfcGh5OiBwaHlAMWMwNjAwMCB7Cj4gLQkJCWNvbXBhdGlibGUgPSAicWNvbSxzYzgxODB4LXFt
cC1wY2llLXBoeSI7Cj4gKwkJCWNvbXBhdGlibGUgPSAicWNvbSxzbTgxNTAtcW1wLWdlbjN4MS1w
Y2llLXBoeSI7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHBjaWUwX3BoeSBrZWVwIGFuIFND
ODE4MFgtc3BlY2lmaWMgY29tcGF0aWJsZSBpbnN0ZWFkIG9mIHVzaW5nIGEKYmFyZSBxY29tLHNt
ODE1MC1xbXAtZ2VuM3gxLXBjaWUtcGh5PwoKUGVyIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy93cml0aW5nLWJpbmRpbmdzLnJzdCwgU29DIGRldmljZXMKc2hvdWxkIGNhcnJ5IGEg
U29DLXNwZWNpZmljIGNvbXBhdGlibGUgc28gdGhlIGRyaXZlciBjYW4gZGlzdGluZ3Vpc2ggdGhl
CmhhcmR3YXJlIGxhdGVyIHdpdGhvdXQgYnJlYWtpbmcgRFQgQUJJIGNvbXBhdGliaWxpdHkuCgpJ
biBkcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtcGNpZS5jLCBxY29tLHNtODE1MC1x
bXAtZ2VuM3gxLXBjaWUtcGh5CmFsc28gYmluZHMgdG8gc204MjUwX3FtcF9nZW4zeDFfcGNpZXBo
eV9jZmcuICBCZXlvbmQgc3dpdGNoaW5nIHRvIHRoZSB2NCB4MQpyZWdpc3RlciBsYXlvdXQsIHRo
YXQgcmVwbGFjZXMgYWxsIFNDODE4MFggVFgsIFJYLCBQQ1MsIGFuZCBQQ1NfTUlTQyBpbml0CnRh
YmxlcyB3aXRoIFNNODI1MCB0dW5pbmcgdmFsdWVzLCBpbmNsdWRpbmcgZXF1YWxpemVyIGFuZCBw
cmVzZXQgc2V0dGluZ3MuCgpTaW5jZSBvbmx5IEdlbjIgeDEgd2FzIHRlc3RlZCwgc3dhcHBpbmcg
dGhvc2UgYW5hbG9nIGFuZCBlcXVhbGl6YXRpb24gdGFibGVzCnJpc2tzIHNpZ25hbCBpbnRlZ3Jp
dHkgaXNzdWVzIG9yIEdlbjMgbGluay10cmFpbmluZyBmYWlsdXJlcyBvbiBTQzgxODBYClBDSWUw
LgoKQ29uc2lkZXIgYWRkaW5nIGFuIFNDODE4MFggeDEgY29tcGF0aWJsZSB0bwpEb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L3Fjb20sc2M4MjgweHAtcW1wLXBjaWUtcGh5Lnlh
bWwsCnBhaXJlZCB3aXRoIGFuIFNDODE4MFggeDEgcW1wX3BoeV9jZmcgb3Igd2l0aApxY29tLHNt
ODE1MC1xbXAtZ2VuM3gxLXBjaWUtcGh5IGFzIGEgZmFsbGJhY2sgb25jZSBHZW4zIHR1bmluZyBp
cyB2ZXJpZmllZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMDI2MjAuODcyNDQwLTEtYWRtaW5AbXN3aW4ubWU/cGFydD0x
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
