Delivery-date: Mon, 14 Dec 2026 15:17:14 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6ra-001ug1-0i
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:17:14 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B41CD202AD6
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:17:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Qi94yXs8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8ZlVAxM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257834;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pMyv4NnafgJIjFqrLzH/uDK4lnD+lq4NyIGj4LgK5Dg=;
	b=TvziHPQ20XSOpMAUllZcJUpne7D91pjKtYuraYLqE/fOOJ5oNneG0JN9qwd0E1rHGssqvW
	YicN9mimxRlZM0lltC0e5evgNnPicH+waMh5J6gP5OZ3DW9tTNkppg8eZ6MXCvXivBUCzv
	WTDJuPwRjMy3/J25xlqepz8821W99ng5Rig3Xp4XfuHwuhhRKQRFIF+OOa+YuREgOS1KM4
	Ya7GttpEdQATshobj8UTPH1OErwMrekhBElAT/GUakHmEd7zMw7DFaU1cX/yJKV2sCaxl+
	Lvf0q0hrQ/cnkNyhG6GsNJIYVfLhNGFQrHu/lvzpKqnJFlz9FyI/HFanKbNLRQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Qi94yXs8;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Y8ZlVAxM;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257834; a=rsa-sha256;
	cv=none;
	b=P1U+u4P2NLwE9HlviLaUbWsBfJt51R9Jugp2NHwR1u+q0k8N64bdczfS1O56tsoSrnYnAw
	Fti7yZ1/ls7FXfo/gq5e4bEdbO7jjsk2TgCsnNY4hVxN/TNF6ArDDAV6hJc9EODrxyeXxv
	EtdrxT2HYcOGIMH7xgQGTy1Evprg9WnJOt5V7p8c6FOUr+mQ+meq46BxOaV9Ne2AOWzgSB
	l9ZMi3SyWTea4wuKMaNiX4cQdnUyRLT8GjmPXpqtavd4NQ29a09gbRBnOynkyJiTYdeQqj
	JJyI7dvyi3EwAoQQ53DwSor2n2EVBeYaeWJIEh7XPgXWpQiWYH9VS5kyM1TEEw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pMyv4NnafgJIjFqrLzH/uDK4lnD+lq4NyIGj4LgK5Dg=; b=Qi94yXs8R55Yp4
	8inJqoIfH/HQsTU1iXk/7f7I9g1xCnr0/d3D2s7yT+hCJ+GZwXWVv5CtdSDVsLeph86ThdxZL6uG7
	FDZTOXzI8C0yt/abG1UreDPxkO4xf0I/zTHpvH2WKHr4DeC00gWw/ElBiNI/8d/duZ11z7HRygGII
	zAOo7OIeOufmXshQH6I9weN08G9eapq6HRnyhnJKSRNem6fS9ZNxzk4QLMGyp3etTfci1XrcMJIVz
	LP0WGrrvUVnHaRb0/FB+QiHp5W3u1QrypV/6Mna3G/eTedKQ28nUGXdfjdxg3iEqrhVnmiIPFQl74
	FYUZ0N23jZRNlLClpdJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qc-00000007nUR-2lVH;
	Mon, 14 Dec 2026 14:16:14 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qZ-00000007nOm-0XT9
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:12 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso635335e9.0
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257769; x=1797862569; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMyv4NnafgJIjFqrLzH/uDK4lnD+lq4NyIGj4LgK5Dg=;
        b=Y8ZlVAxM5YDFsJeSdsWl6YLwd6eaZeyYRIPbTcPsAaruGqnCQYNXy67HuTx9x0MCH5
         DX4Op8UCAQ6L65Jcm4CtvaGhNVgg9Wg5yxE9xBoa7SDGbtHGNbpITj1GrSHXvXRvOs3q
         skC5TiqtFbvVEzMrtyH+YZ63Ied9i89IKtGwtkzoVrhA/de9gzyvMbAd+aF19TaFBVvZ
         +og1TmFIk4BmKQrMAzf1PdFOSy6g176ex4u2rF1Hld9kn2oUNdDf8Ot9a5kjtCAZMDIG
         1ZMLoWQJJatUKTFVKBKdOi25Yw97izHsK1FNyINNNOAG/P4jif/UBv8ktBNKyZeNVFYp
         phlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257769; x=1797862569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMyv4NnafgJIjFqrLzH/uDK4lnD+lq4NyIGj4LgK5Dg=;
        b=Qvux7QKGNYvMitiagvWfbSL+UdK0C2bibexfCrc2Or9aCeX/lLflNvzBs36ZDC3yD6
         XtyVtBbU69ZI67LT0yW3Up3McCYTogy8baduIdBTxQ56/NDwKgHktOGOW8snOgpcquzp
         yjZUZvuFE9tHSsviPIMXDQGraQcBZyrpwYMtRQGXutVCNIT9bb+dG+gj73aLS/g+sZt7
         QmgDevWYkMbWzBilNWAMy5W1xQOeTDzJzXQn4260l0Qz+saz5XVgMnMSlllER+sbsJWi
         MC4a110x4cqo6n3gYQQ/468hAwvAHE5S8xem3SdhXe9gEKnEwexqvMCm3OWdoZ7c0dqa
         BEZg==
X-Gm-Message-State: APuU4Z/WBAhArtIcw4L6UO2sYvQnNyS4uwO3FxDDhG97qTJMO7rSLr8s
	XmWIg3ZDldzGRtynyB0fa3KPhuHeNUjC+Pj/CUjIwBAyRMyGWLf5vK4kjA+7fzyCp/8=
X-Gm-Gg: AZFdTZdqD+w3Bl/XjGfEokC5s+ZDqymPnmlG3vvIB7t/Y15Vhqx1jGLzyDOCAqy2n7N
	ziCd1P2hxrwK7WMWKHvyaTq5Jroe32AtbGCTU8zd2mkw2K/RiGUuMbTDDAtazUuBcf4o1sLSu0J
	6+RkP22uLt1y/jzLgnl9h6cYAWaxDe6vsQ9XITKXCI1q6EjHr/0fH4fIv5HJCqlaJSiaKH0tZWo
	Cq70qVTnhlpcSgWBpsBOViMO+UEqhXsANJjHWK2MmwMn4K8t6iNpwDwTUeKAe2At0V1FNIMC87+
	uRMiGwyAUzCndrmc3AJu0pY77ZV80hGyrgliqjFcOeaq3wWGzWKX/qOClM6OCbEKsc6hqhGbw+k
	28N+2TSKZfPDXsugmSHeKqnYKUPSNtLzLjJT/72XcaY1WEA3SWfTtwPOcmn0mMaBAWQFY+7f1cV
	YmgXUV1vGiBjHx2W/Nr8bKlg35zrcPkkJ4EXAMSTR05yONr4WicXb98KH5OnXyFuFTIWGhTEHzF
	UCDbEXRImqZYwyh7zKJIndu58fbajk5LLi+Zzbx19qh/Ffxw7BcMgH1LxW8eWzQ0e+2fVuLFr74
	a0adVev5y8aR+PEQ18pVwaeq+EZGpZhFOKGc5D8iPhMOYdQ9W3R2FOz0KMJof7SzGMQysg==
X-Received: by 2002:a05:600d:b:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bd896a8af5mr2174475e9.12.1797257769200;
        Mon, 14 Dec 2026 06:16:09 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:08 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 5/8] images: fix FIT image clean-up and drop dead targets line
Date: Mon, 14 Dec 2026 17:15:55 +0300
Message-ID: <20261214141558.395767-6-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061611_183693_FDB5AC7A 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The FIT image target was added in commit 2b947570fa46 ("images:
    add barebox FIT image target") together with a line targets += $(fit-name)
    where the variable is spelled fit-name, but the actual variable introduced
    in the same commit is called fit-image. $(fit-name) expands to the empty
   string, so the line is a no-op and has been since th [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
                             [list.dnswl.org]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: B41CD202AD6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: aeekmoxy4m34otwrtg7sq8beyoq6b35u

The FIT image target was added in commit 2b947570fa46 ("images: add barebox
FIT image target") together with a line

	targets += $(fit-name)

where the variable is spelled fit-name, but the actual variable introduced
in the same commit is called fit-image.  $(fit-name) expands to the empty
string, so the line is a no-op and has been since the target was added.
The FIT image still ends up in $(targets) because of the generic

	targets += $(image-y) pbl.lds barebox.x ...

line, which already contains $(fit-image) through

	image-$(CONFIG_BOARD_GENERIC_FIT) += $(fit-image)

so remove the dead line instead of correcting the spelling.

The real breakage is in clean-up: scripts/Makefile.clean evaluates the
kbuild file without including include/config/auto.conf, so both
CONFIG_BOARD_GENERIC_FIT and CONFIG_ARCH_LINUX_NAME are empty there and
$(fit-image) expands to barebox-.fit.  Even with the configuration
available, barebox-<arch>.fit is not matched by any of the clean-files
glob patterns, so "make clean" leaves the FIT image behind.  Add *.fit to
the pattern list, which does not depend on the configuration being
visible to the clean sub-make.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 images/Makefile | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/images/Makefile b/images/Makefile
index 876e69e478..227cedecab 100644
--- a/images/Makefile
+++ b/images/Makefile
@@ -205,7 +205,6 @@ image-$(CONFIG_BOARD_GENERIC_DT) += barebox-dt-2nd.img
 fit-image = barebox-$(CONFIG_ARCH_LINUX_NAME).fit
 FILE_$(fit-image) = barebox-dt-2nd.img
 image-$(CONFIG_BOARD_GENERIC_FIT) += $(fit-image)
-targets += $(fit-name)
 
 ifdef CONFIG_ARM
 pblb-$(CONFIG_PBL_SINGLE_IMAGE) += start_pbl
@@ -272,7 +271,7 @@ $(flash-list): $(image-y-path)
 $(symlink-y-path): $(obj)/$$(SYMLINK_TARGET_$$(@F)) FORCE
 	$(call if_changed,symlink_quiet)
 
-clean-files := *.pbl *.pblb *.elf *.map start_*.imximg *.img barebox.z start_*.kwbimg \
+clean-files := *.pbl *.pblb *.elf *.map *.fit start_*.imximg *.img barebox.z start_*.kwbimg \
 	start_*.kwbuartimg *.socfpgaimg *.mlo *.t20img *.t20img.cfg *.t30img \
 	*.t30img.cfg *.t124img *.t124img.cfg *.mlospi *.mlo *.mxsbs *.mxssd *.rkimg \
 	start_*.simximg start_*.usimximg start_*.pimximg start_*.psimximg *.zynqimg \
-- 
2.56.1



